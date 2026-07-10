# FiveM Open World Server Framework

A complete, production-ready FiveM server framework with all essential features for a fully functional multiplayer GTA V experience.

## 🎮 Features Included

- ✅ **Player Management** - Spawning, character creation, persistence
- ✅ **Vehicle System** - Spawning, driving, damage, fuel, impound
- ✅ **Property System** - Buy/sell properties, interior decorating, safe storage
- ✅ **Job System** - Taxi, Delivery, Police, Security Guard, Mechanic
- ✅ **Economy System** - Banking, salary, transactions, ATM
- ✅ **Inventory System** - Items, weapons, weight limits, drops
- ✅ **Permission System** - Admin, moderator, jobs, gangs
- ✅ **Combat System** - Weapons, damage, health, death system
- ✅ **Character Customization** - Clothing, tattoos, appearance
- ✅ **Database** - MySQL integration with ox_lib
- ✅ **Admin Commands** - Full admin panel
- ✅ **Robustness** - Error handling, logging, security

## 📋 Prerequisites

- FiveM Server installed
- MySQL/MariaDB database
- Lua knowledge (basic)
- ox_lib dependency (included)

## 🚀 Quick Start

1. Extract all resources to your `resources` folder
2. Configure `server.cfg` with your server settings
3. Update `resources/fivem-core/config.lua` with your database credentials
4. Start your FiveM server
5. Connect and enjoy!

## 📁 Folder Structure

```
resources/
├── fivem-core/              # Core server framework
├── player-management/       # Player spawning & creation
├── vehicle-system/          # Vehicle management
├── property-system/         # Properties & housing
├── job-system/              # Jobs (taxi, delivery, police, etc)
├── economy-system/          # Banking & money
├── inventory-system/        # Items & inventory
├── admin-system/            # Admin commands
├── combat-system/           # Combat & damage
├── character-customization/ # Clothing & appearance
└── database/                # SQL migrations & setup
```

## 🔧 Configuration

All configuration files are in `resources/fivem-core/config.lua`. Customize:
- Server settings
- Database credentials
- Job details
- Spawn locations
- Starting money
- Vehicle prices

## 📚 Usage

### Player Commands
- `/job [jobname]` - Apply for a job
- `/bank` - Open banking menu
- `/inventory` - Open inventory
- `/properties` - View your properties
- `/character` - Customize character

### Admin Commands
- `/admin` - Open admin panel
- `/kick [id] [reason]` - Kick player
- `/ban [id] [reason]` - Ban player
- `/givemoney [id] [amount]` - Give money
- `/giveitem [id] [item] [amount]` - Give item

## 🗄️ Database Setup

Run the SQL migration file to create all tables:
```sql
-- Located in resources/database/migrations.sql
```

## 🛠️ Troubleshooting

- **Database connection failed**: Check config.lua credentials
- **Resource won't start**: Check console for Lua errors
- **Players can't spawn**: Verify spawn locations in database
- **Items not saving**: Ensure MySQL is running

## 📝 License

This framework is provided as-is for educational and private server use.

## 💬 Support

For issues and questions, refer to the FiveM documentation or check the config files for detailed comments.

---

**Ready to create an amazing server!** 🚀
