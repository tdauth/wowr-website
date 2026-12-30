#!/bin/bash

./formatmapdata.sh ../data/Heroes.txt ./heroes.html &
./formatmapdata.sh ../data/Buildings.txt ./buildings.html &
./formatmapdata.sh ../data/Players.txt ./players.html &
./formatmapdata.sh ../data/Clans.txt ./clans.html &
./formatmapdata.sh ../data/Classes.txt ./classes.html &
./formatmapdata.sh ../data/ClassesOverview.txt ./classes-overview.html &
./formatmapdata.sh ../data/Races.txt ./races.html &
./formatmapdata.sh ../data/Units.txt ./units.html &
./formatmapdata.sh ../data/Spells.txt ./spells.html &
./formatmapdata.sh ../data/Items.txt ./items.html &
./formatmapdata.sh ../data/Npcs.txt ./npcs.html &
./formatmapdata.sh ../data/Quests.txt ./quests.html &
./formatmapdata.sh ../data/Researches.txt ./researches.html &
./formatmapdata.sh ../data/Resources.txt ./resources.html &
./formatmapdata.sh ../data/Bosses.txt ./bosses.html &
./formatmapdata.sh ../data/Professions.txt ./professions.html &
./formatmapdata.sh ../data/ProfessionsOverview.txt ./professions-overview.html &
./formatmapdata.sh ../data/Mounts.txt ./mounts.html &
./formatmapdata.sh ../data/ChatCommands.txt ./chatcommands.html &
./formatmapdata.sh ../data/HeroJourney.txt ./herojourney.html &
./formatmapdata.sh ../data/Zones.txt ./zones.html &
./formatmapdata.sh ../data/Recipes.txt ./recipes.html &
./formatmapdata.sh ../data/Achievements.txt ./achievements.html &
./formatmapdata.sh ../data/Equipment.txt ./equipment.html &
./formatmapdata.sh ../data/Attributes.txt ./attributes.html &
./formatmapdata.sh ../data/Skins.txt ./skins.html &
./formatmapdata.sh ../data/Credits.txt ./credits.html &
./formatmapdata.sh ../data/Properties.txt ./properties.html &
./formatmapdata.sh ../data/InfoQuests.txt ./infoquests.html &
./formatmapdata.sh ../data/CalendarEvents.txt ./calendarevents.html &
./formatmapdata.sh ../data/StartLocations.txt ./startlocations.html &
./formatmapdata.sh ../data/DamageCalculationTable.txt ./damagecalculationtable.html &


for f in ../data/Race-*
do
    o=${f##*-}
    o=${o%.txt}
    ./formatmapdata.sh "$f" "./$o.html" &
done

for f in ../data/ChangeLog-*
do
    o=${f##*-}
    o=${o%.txt}
    ././formatmapdatachangelog.sh "$f" "./ChangeLog$o.txt" &
done


# tidy \
#    -indent \
#    --indent-spaces 2 \
#    -quiet \
#    --tidy-mark no \
#    *.html > tidy_output.txt

wait

echo "Done."
