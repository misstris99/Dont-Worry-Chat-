
class_name GameState
extends RefCounted

const TOTAL_STREAMS := 5
const ACTIONS_PER_STREAM := 6

const BASELINE_PRESSURE := {
    1: {"energy": 0, "burnout": 0, "mood": 0},
    2: {"energy": -3, "burnout": 6, "mood": -2},
    3: {"energy": -4, "burnout": 10, "mood": -4},
    4: {"energy": -5, "burnout": 14, "mood": -6},
    5: {"energy": -6, "burnout": 18, "mood": -8}
}

const VIEWER_TARGETS := {
    1: 110,
    2: 110,
    3: 112,
    4: 115,
    5: 118
}

# Current game state
var stream_number: int = 0
var actions_used: int = 0

var energy: int = 100
var burnout: int = 0
var mood: int = 0
var viewers: int = 100

var stream_start_viewers: int = 100
var viewer_goal: int = 110

var collapsed: bool = false
var game_finished: bool = false


# Start a fresh game
func start_new_game() -> void:
    stream_number = 0
    actions_used = 0

    energy = 100
    burnout = 0
    mood = 0
    viewers = 100

    collapsed = false
    game_finished = false

    start_next_stream()


# Start the next stream and apply baseline pressure
func start_next_stream() -> void:
    if collapsed or game_finished:
        return

    if stream_number >= TOTAL_STREAMS:
        game_finished = true
        return

    stream_number += 1
    actions_used = 0

    var pressure: Dictionary = BASELINE_PRESSURE[stream_number]

    apply_stat_changes(
        pressure["energy"],
        pressure["burnout"],
        pressure["mood"],
        0
    )

    stream_start_viewers = viewers

    var target_percentage: int = VIEWER_TARGETS[stream_number]

    viewer_goal = int(ceil(
        float(stream_start_viewers * target_percentage) / 100.0
    ))


# Action limit
func can_take_action() -> bool:
    return (
        not collapsed
        and not game_finished
        and actions_used < ACTIONS_PER_STREAM
    )


func consume_action() -> bool:
    if not can_take_action():
        return false

    actions_used += 1
    return true


func actions_remaining() -> int:
    return ACTIONS_PER_STREAM - actions_used


# Apply changes to the player's actual stats
func apply_stat_changes(
    energy_change: int,
    burnout_change: int,
    mood_change: int,
    viewer_change: int
) -> void:
    energy = clampi(energy + energy_change, 0, 100)
    burnout = clampi(burnout + burnout_change, 0, 100)
    mood += mood_change
    viewers = maxi(viewers + viewer_change, 0)

    check_collapse()


# Collapse ending condition
func check_collapse() -> bool:
    if energy <= 0 or burnout >= 100:
        collapsed = true

    return collapsed


# Check whether the stream's viewer goal was reached
func has_reached_viewer_goal() -> bool:
    return viewers >= viewer_goal
