-- mod-forever-hunter: French (frFR) texts for players on a French client.
--
-- The Summon Hawk creature (9500300) gets its French name, and Shadowstrike and Thunderstrike
-- (17074, 17223) the French version of the description that stands in for their ranged procs
-- (see mod_forever_hunter_2026_10_16_00.sql). The items' frFR rows ship with AzerothCore, so only
-- their description changes. The message the module sends goes in module_string (English) and
-- module_string_locale (French); its id must match src/ForeverHunter.cpp. Idempotent: safe to run
-- again.

DELETE FROM `creature_template_locale` WHERE `entry` = 9500300 AND `locale` = 'frFR';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES
    (9500300, 'frFR', 'Faucon', '');

UPDATE `item_template_locale` SET
    `Description` = 'Chances quand vous touchez à distance : votre familier draine de 100 à 180 points de vie de la cible, davantage avec sa puissance des sorts. Si votre familier ne la combat pas, c''est vous qui la drainez.'
WHERE `ID` = 17074 AND `locale` = 'frFR';

UPDATE `item_template_locale` SET
    `Description` = 'Chances quand vous touchez à distance : Chaîne d''éclairs frappe jusqu''à 3 cibles et leur inflige de 150 à 250 points de dégâts de Nature.'
WHERE `ID` = 17223 AND `locale` = 'frFR';

DELETE FROM `module_string` WHERE `module` = 'mod-forever-hunter';
INSERT INTO `module_string` (`module`, `id`, `string`) VALUES
    ('mod-forever-hunter', 1, 'Your pet won''t start a new fight: {} is not in combat.');

DELETE FROM `module_string_locale` WHERE `module` = 'mod-forever-hunter';
INSERT INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
    ('mod-forever-hunter', 1, 'frFR', 'Votre familier n''engagera pas un nouveau combat : {} n''est pas en combat.');
