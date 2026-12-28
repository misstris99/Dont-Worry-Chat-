# Project context

I'm a 2nd-year CS student building a small game in Godot 4 (GDScript) for a club's game-dev round 2. I know C++ but I'm a beginner in Godot, so explain every piece of code you write in plain language, keep it simple, use tabs, and don't use plugins or addons.

Prompt theme: Unreliable Mechanic. My game is called Don't Worry, Chat!

Idea: I'm a viewer-donator watching a streamer. A cheerful blob manager (it speaks like a corporate assistant and sincerely believes it's helping) and a stat dashboard keep saying she's fine, but her face and her Check in lines tell the truth. The unreliable mechanic is the dashboard the player relies on to decide what to do.

Structure: 5 streams with 6 actions each. Four actions: Donate, Comment (supportive, neutral or pressuring), Suggest a break, Check in. The real values live in an Autoload called GameState: energy 100, mood 70, burnout 0, viewers 100. The UI never reads those directly; it reads through a function Liar.display(stat, true_value, day) that lies more as the days go on. Collapse if energy is 0 or below, or burnout is 100 or above. Endings: C collapse, A finished with burnout below 40, B finished with burnout 40 to 99.

Current project (folder unreliable-mechanic, Godot 4.8): scenes/main.tscn and scenes/main.gd, scripts/game_state.gd (currently a RefCounted class created by main.gd), assets/.

Target structure from the plan: scenes/ (title, stream, reveal), scripts/ (game_state.gd as an Autoload, liar.gd, dialogue.gd, stream.gd, reveal.gd), art/, audio/, fonts/. Build on the existing code; don't recreate the project.

My work style: I will paste you the relevant design section for each task. Give me small, working pieces and tell me what to check, not the whole game.

# Rules for the agent

- Work on one playbook task at a time, and only on what I ask: one function or one scene per request.
- Show code in the chat so I can type it myself. Don't edit .gd or .tscn files unless I ask you to.
- Explain the code before I accept it, and list what I should test.
- Don't invent game numbers or rules. If I haven't pasted the design section you need, ask for it.
- Don't write the character dialogue or ending lines. I write those.
- Git: one branch per task. Never commit, merge or push unless I ask. main must always run.
- After a task, remind me to add a row to DECISIONS.md. Don't fill it in for me.
