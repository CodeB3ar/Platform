# Project rules

## Level edits

- Do not add new platforms to fix a gap. Tell the user the exact cells of the
  gap. The user edits the level.
- Only the floor has collision. Rails, beams and rope have no collision.
  Frame bridge (cells 26-31, row 26): the floor is all of atlas 15:9, 16:9,
  17:9. The player stands on the top edge of these tiles, level with the
  other floor at row 26. The beams and frame below (15:10, 17:10, 15:11,
  16:11, 17:11) have no collision.
  Rope bridge (cells 33-37): the rope row 25 (0:7, 1:7, 2:7) has no collision.
  The floor row 26 (0:8, 1:8, 2:8) is solid.
- Spikes (atlas 3:9) have no collision. The player falls through them.

## Credits

When the project uses a tutorial, a script from someone else, or an asset pack,
add an entry to the credits text in `scenes/Credits.tscn`.

Ask the user with the question tool first. Then add the entry.
An entry has a short title, the author, and the link.

Do not add entries for the user's own work.
