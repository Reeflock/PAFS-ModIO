# PAFS-ModIO changelog

## 1.1.1

- Fixed an existing-save issue where the first shop could lose its PAFS stock after the mod was disabled and re-enabled. On Windows 2.51, both core shards returned on the first visit without another 24-hour skip.
- Track sold-out PAFS stacks so stock recovery respects the vendor's normal restock schedule.
- Recheck Cyberware Capacity, RAM, and skill progression caps at checkout. If the player can use fewer shards by the time the purchase goes through, checkout reduces the quantity and charges only for the shards transferred.

The release ZIP passed local REDmod validation for Windows, Mac, PlayStation 5, Xbox Series X|S, and Nintendo Switch 2.
