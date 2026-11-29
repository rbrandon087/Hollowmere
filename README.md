# Hollowmere: The Narrator Awakens
 
Hollowmere is a text-based Dungeons & Dragons-style adventure where an AI Dungeon Master runs the story and you decide what your character says and does.
 
I built it because I never got to play D&D in person with a group. I wanted a way to experience it online, in a reading format: pick a race and class, play through a campaign, and save it to come back to later.
 
## Screenshots
 
![Title screen](screenshots/title.png)
![Character creation](screenshots/setup.png)
![Gameplay](screenshots/gameplay.png)
 
## Features
 
- **Sign in with Google**, so each player has their own saved adventures.
- **Build a character:** choose a genre (Horror, Fantasy, or both), a race, a class, and a background, or write your own backstory.
- **Ability scores rolled on the server** with the 4d6-drop-lowest rule, plus starting gear for each class.
- **An AI Dungeon Master** narrates the world, voices every character, and weaves your background into the story.
- **Real d20 rolls:** when an action is risky, the DM asks for a roll, the server rolls it, and the DM narrates the result. Natural 20s glow gold and natural 1s turn red.
- **Live character sheet:** ability modifiers, inventory, and armor and hit points calculated from your class, stats, and gear.
- **Save and continue:** every turn is saved, so you can leave and pick up exactly where you left off.
- **How to Play guide** for players who have never played D&D.
## Tech stack
 
| Layer | Tools |
| --- | --- |
| Backend | Python, Flask |
| Database | PostgreSQL, psycopg |
| AI | OpenAI Responses API |
| Login | Google OAuth (Authlib) |
| Frontend | HTML, CSS, vanilla JavaScript (fetch, async/await), Jinja templates |
 
## How it works
 
Every action in the game follows the same path from the browser to the database and back:
 
1. The player types a move and clicks **Act**. JavaScript sends it to the Flask API with `fetch`.
2. Flask checks that the player is logged in (401 if not) and owns the campaign (404 if not).
3. `ask_dm` loads the whole story so far from the `turns` table, saves the new move, and builds the DM's instructions from the character's race, class, background, stats, and items.
4. The story and instructions go to the OpenAI API, and the DM's reply is saved back to Postgres.
5. Flask returns JSON, and JavaScript adds the reply to the story.
The AI doesn't remember anything by itself. The database does: every turn, the full story is reloaded and sent again, which is why a campaign survives leaving the game or restarting the server.
 
To keep the game fair, dice rolls, ability scores, armor, and hit points are all calculated on the server, so a player can't change them from the browser console. All SQL uses `%s` placeholders to prevent SQL injection.
 
## Challenges and what I learned
 
The hardest part was connecting every layer so the game works end to end: designing the Postgres tables, writing the Flask API routes, and using `fetch` in JavaScript to load the story and character sheet, so a player can leave and pick up exactly where they left off.
 
**A security bug I found and fixed.** I wrote a function, `own_campaigns`, to make sure players can only open their own campaigns, so nobody can hijack someone else's story. At first it was missing `.fetchone()`, so it checked the query object instead of the actual row. That object is never empty, so the function always returned true, which meant anyone could open anyone's campaign. I added `.fetchone()` so it checks for a real matching row, then tested it from the browser console by requesting another player's campaign. It correctly answered "You do not own this campaign."
 
## What's next
 
- **Taking damage:** when your character gets hurt, the HP bar goes down and stays down between sessions.
- **A phone app:** turn Hollowmere into a full app you can install and play on your phone.
## Running it locally
 
You need Python 3, PostgreSQL, an OpenAI API key, and a Google OAuth client with `http://127.0.0.1:5000/callback` as an authorized redirect URI.
 
1. Clone the repo and set up a virtual environment:
```bash
git clone https://github.com/rbrandon087/Hollowmere.git
cd Hollowmere
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```
 
2. Create the database, its tables, and the starting race and class data:
```bash
createdb hollowmere
psql hollowmere < schema.sql
psql hollowmere < seed.sql
```
 
3. Create a `.env` file in the project folder. It is listed in `.gitignore`, so your keys never reach GitHub.
```bash
DATABASE_URL=postgresql://localhost/hollowmere
OPENAI_API_KEY=your-openai-key
FLASK_SECRET_KEY=any-long-random-string
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
```
 
4. Start the server and open http://127.0.0.1:5000:
```bash
python3 app.py
```
 