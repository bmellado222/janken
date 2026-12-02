-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: jankendb
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `articles`
--

DROP TABLE IF EXISTS `articles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articles` (
  `articleId` int NOT NULL AUTO_INCREMENT,
  `articleTitle` varchar(50) NOT NULL,
  `dateCreated` date NOT NULL,
  `articleLink` varchar(255) NOT NULL,
  `articleThumbnailUrl` varchar(255) NOT NULL,
  `articleLogoUrl` varchar(255) NOT NULL,
  `articleTopic` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`articleId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articles`
--

LOCK TABLES `articles` WRITE;
/*!40000 ALTER TABLE `articles` DISABLE KEYS */;
INSERT INTO `articles` VALUES (1,'TEKKEN 8 Patch Notes v1.12.01','2025-02-17','https://www.bandainamcoent.com/news/tekken-8-patch-notes-v1-12-01','https://gaming-cdn.com/images/news/articles/8486/cover/1000x563/heihachi-mishima-gets-a-trailer-for-its-appearance-on-tekken-8-ahead-of-october-3-on-release-cover66f2c87a7ad65.jpg','https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/apps/1778820/3ffacb2d80bbe1d77f006ce9244db1fc75ee7759.ico','tekken8'),(2,'12.02.2024 update','2024-12-02','https://www.streetfighter.com/6/buckler/battle_change/20241202','https://www.streetfighter.com/6/buckler/assets/images/battle_change/sns/update.jpg','https://pbs.twimg.com/media/FivwyqpXkAI2wXe.png','streetfighter6'),(3,'02.05.2025 update','2025-02-05','https://www.streetfighter.com/6/buckler/battle_change/20250205','https://images.gamewatcherstatic.com/image/file/5/65/126505/Street-Fighter-6-Key-Art.jpg','https://pbs.twimg.com/media/FivwyqpXkAI2wXe.png','streefighter6'),(4,'TEKKEN 8 Patch Notes v1.09.01','2024-10-28','https://www.bandainamcoent.com/news/tekken-8-patch-notes-v1-09-01','https://media.graphassets.com/fqBzXb2RamtH5XS2tedb','https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/apps/1778820/3ffacb2d80bbe1d77f006ce9244db1fc75ee7759.ico','tekken8'),(5,'06.26.2024 update','2024-06-26','https://www.streetfighter.com/6/buckler/battle_change/20240626','https://www.streetfighter.com/6/buckler/assets/images/battle_change/sns/update.jpg','https://pbs.twimg.com/media/FivwyqpXkAI2wXe.png','streetfighter6'),(6,'TEKKEN 8 Patch Notes v1.08.01','2024-09-30','https://www.bandainamcoent.com/news/tekken-8-patch-notes-v1-08','https://media.graphassets.com/g3hM7LXlTuCfTESZvksX','https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/apps/1778820/3ffacb2d80bbe1d77f006ce9244db1fc75ee7759.ico','tekken8');
/*!40000 ALTER TABLE `articles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `charactercombos`
--

DROP TABLE IF EXISTS `charactercombos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charactercombos` (
  `characterComboId` int NOT NULL AUTO_INCREMENT,
  `FightingCharacter_fightingCharacterId` int NOT NULL,
  `FightingCharacter_FightingGames_fightingGameId` int NOT NULL,
  `characterComboStart` varchar(25) NOT NULL,
  `characterComboDamage` int NOT NULL,
  `characterComboHitCount` int NOT NULL,
  `characterComboDifficulty` varchar(45) NOT NULL,
  `characterComboSequence` varchar(510) DEFAULT NULL,
  PRIMARY KEY (`characterComboId`,`FightingCharacter_fightingCharacterId`,`FightingCharacter_FightingGames_fightingGameId`),
  UNIQUE KEY `CharacterCombosID_UNIQUE` (`characterComboId`),
  KEY `fk_CharacterCombos_FightingCharacter1_idx` (`FightingCharacter_fightingCharacterId`,`FightingCharacter_FightingGames_fightingGameId`),
  CONSTRAINT `fk_CharacterCombos_FightingCharacter1` FOREIGN KEY (`FightingCharacter_fightingCharacterId`, `FightingCharacter_FightingGames_fightingGameId`) REFERENCES `fightingcharacter` (`fightingCharacterId`, `FightingGames_fightingGameId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charactercombos`
--

LOCK TABLES `charactercombos` WRITE;
/*!40000 ALTER TABLE `charactercombos` DISABLE KEYS */;
INSERT INTO `charactercombos` VALUES (1,1,1,'Normal Hit',66,10,'Easy','uf,2,>,df,1,2,1,>,f,2,1,>,f,2,2,>,2,t,>,f,f,n,1+2'),(2,1,1,'Normal Hit',75,11,'Intermediate','f,3,2,>,b,2,>,df,1,2,1,bh,>,1,>,f,2,2,>,2,t,>,f,f,n,3,1,2,>,2'),(3,2,1,'Counter Hit',87,10,'Hard','b,1,>,b,2,f,4,>,b,2,4,>,f,f,n,d,df,f,3,>,uf,3+4,t,>,b,2,1,fh,>,2,2'),(4,2,1,'Counter Hit',75,9,'Hard','f,3,>,d,n,f,d,df,f,3,4,>,d,3+4,2,t,>,f,f,n,b,2,1,fh,>,2,2'),(5,3,2,'Normal Hit',75,11,'Intermediate','f,3,2,>,b,2,>,df,1,2,1,bh,>,1,>,f,2,2,>,2,t,>,f,f,n,3,1,2,>,2');
/*!40000 ALTER TABLE `charactercombos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `charactermove`
--

DROP TABLE IF EXISTS `charactermove`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charactermove` (
  `characterMoveId` int NOT NULL AUTO_INCREMENT,
  `FightingCharacter_fightingCharacterId` int NOT NULL,
  `FightingCharacter_FightingGames_fightingGameId` int NOT NULL,
  `characterMoveName` varchar(45) NOT NULL,
  `moveInputSequence` varchar(255) NOT NULL,
  `characterMoveDamage` int NOT NULL,
  `characterMoveHitLevel` varchar(1) NOT NULL,
  `characterMoveStartup` varchar(5) NOT NULL,
  `characterMoveOnHit` varchar(5) NOT NULL,
  `characterMoveOnBlock` varchar(5) NOT NULL,
  `characterMoveRecovery` varchar(5) NOT NULL,
  `characterMoveDescription` varchar(510) DEFAULT NULL,
  PRIMARY KEY (`characterMoveId`,`FightingCharacter_fightingCharacterId`,`FightingCharacter_FightingGames_fightingGameId`),
  UNIQUE KEY `CharacterMoveID_UNIQUE` (`characterMoveId`),
  KEY `fk_CharacterMove_FightingCharacter1_idx` (`FightingCharacter_fightingCharacterId`,`FightingCharacter_FightingGames_fightingGameId`),
  CONSTRAINT `fk_CharacterMove_FightingCharacter1` FOREIGN KEY (`FightingCharacter_fightingCharacterId`, `FightingCharacter_FightingGames_fightingGameId`) REFERENCES `fightingcharacter` (`fightingCharacterId`, `FightingGames_fightingGameId`),
  CONSTRAINT `charactermove_chk_1` CHECK ((`characterMoveHitLevel` in (_utf8mb4'L',_utf8mb4'M',_utf8mb4'H')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `charactermove`
--

LOCK TABLES `charactermove` WRITE;
/*!40000 ALTER TABLE `charactermove` DISABLE KEYS */;
INSERT INTO `charactermove` VALUES (1,1,1,'Quick Hook','b,1',10,'H','i13','+2','-14','r38','<ul>\n     <li>Hold Back input to enter FLK (Flicker Stance).</li>\n     <li>Upon entering FLK Stance, On-Block becomes -2.</li>\n     <li>Has String extensions.</li>\n   </ul>'),(2,3,2,'Quick Hook','b,1',10,'H','i13','+2','-14','r38','<ul>\n     <li>Hold Back input to enter FLK (Flicker Stance).</li>\n     <li>Upon entering FLK Stance, On-Block becomes -2.</li>\n     <li>Has String extensions.</li>\n   </ul>'),(3,1,1,'Left Uppercut','df+1',12,'M','i13','+5','-2','r17','<ul>\n     <li>Press 3 after input to enter LWV (Ducking Left Stance).</li>\n     <li>Press 4 after input to enter RWV (Ducking Right Stance).</li>\n     <li>Press Back and 3 or 4 after input to enter SWY (Back Sway Stance).</li>\n     <li>Press Foward and 3 or 4 after input to enter DCK (Ducking Stance).</li>\n   </ul>'),(4,2,1,'Chopping Elbow','b,1',21,'M','i20','+7','+4','r35','<ul>\n     <li>This move is considered an elbow for purposes of parrying.</li>\n     <li>This move spikes for purposes of floor breaking.</li>\n   </ul>'),(5,2,1,'Orbital Heel Kick','uf,4',20,'M','i24','+26','-5','r22','<ul>\n     <li>This move spikes for purposes of floor breaking.</li>\n   </ul>');
/*!40000 ALTER TABLE `charactermove` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fightingcharacter`
--

DROP TABLE IF EXISTS `fightingcharacter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fightingcharacter` (
  `fightingCharacterId` int NOT NULL AUTO_INCREMENT,
  `FightingGames_fightingGameId` int NOT NULL,
  `fightingCharacterName` varchar(50) NOT NULL,
  `fightingCharacterPortraitUrl` varchar(255) NOT NULL,
  `fightingCharacterOverview` varchar(4096) DEFAULT NULL,
  `fightingCharacterStrength` varchar(2048) DEFAULT NULL,
  `fightingCharacterWeakness` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`fightingCharacterId`,`FightingGames_fightingGameId`),
  UNIQUE KEY `FightingCharacterID_UNIQUE` (`fightingCharacterId`),
  KEY `fk_FightingCharacter_FightingGames_idx` (`FightingGames_fightingGameId`),
  CONSTRAINT `fk_FightingCharacter_FightingGames` FOREIGN KEY (`FightingGames_fightingGameId`) REFERENCES `fightinggames` (`fightingGameId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fightingcharacter`
--

LOCK TABLES `fightingcharacter` WRITE;
/*!40000 ALTER TABLE `fightingcharacter` DISABLE KEYS */;
INSERT INTO `fightingcharacter` VALUES (1,1,'Steve Fox','https://media.graphassets.com/fCB8R5oyTZes3L12Gumi','<p><strong>Steve is an unorthodox counterhit and rushdown character.</strong> As a boxer, he does not use kicks, with the kick buttons instead acting as evasive boxing weaves. He excels at suffocating his opponent with endless pokes and strings, chipping them down if they freeze up, and counterhitting them if they swing back in desperation. His infamous Quick Hook (b+1) is the best counterhit tool in Tekken 8, which combined with his many other counterhits off of strings and other moves, allow him to greatly benefit from getting a beat on his opponent\'s timing.</p>\n<p>Steve has one of the longest movelists in the game, with three primary stances and five secondary stances, giving him a very freeform and flexible approach towards structuring his offense. They are easy to transition into from moves and from other stances, and can be used to layer his mixups and pressure, to dart in and weave around his opponents, or to add safety to his moves. He can get by with small set of core tools, but will reward the specialist. <strong>A great Steve player</strong> will employ a highly unpredictable offense with his large amount of options to harass and annoy the opponent, goading them into fighting back, before catching their careless attempts at retaliation with a brutal, well-timed counter hit.</p>\n<p>Steve\'s unorthodox nature extends to his punishment. Unlike almost all other characters, Steve cannot launch at -15 from either standing or crouching. With his damage mainly coming from counterhits, Steve can struggle to make comebacks against patient players unwilling to swing into him. His extensive movelist and unorthodox nature combine to make him fairly technical to pick up and play.</p>','<ul><li>Some of the best counter hit tools in the game</li><li>Very difficult to whiff punish overall</li><li>Plethora of stances and strings to confuse and outwit opponents</li><li>Great set of Heat Engagers</li><li>Heat makes his strings even more oppressive with chip damage, and temporarily makes him a bonafide grappler</li></ul>','<ul><li>Beginner unfriendly with a deep learning curve</li><li>No standard i15 launcher (i16 crouch, i22 standing) makes for a fairly rigid counter hit fishing gameplan and allows other characters to be more liberal with their unsafe moves</li><li>Susceptible to punch-exclusive parries or sabakis</li><li>Weak set of lows</li><li><em>British</em></li></ul>'),(2,1,'Bryan Fury','https://media.graphassets.com/TYE4FpfT8uX7VmQeTpjn','<p><strong>Bryan is Tekken\'s keep-out and counter hit monster.</strong> It is scary to press buttons against Bryan due to his plethora of CH-launching attacks and high combo damage. It is scary to not press buttons against Bryan due to his strong pressure tools, lows and the infamous Taunt Jet Upper, an unblockable launcher. Playing Bryan requires demanding execution, a mastery of Tekken fundamentals, and an understanding of how to stoke tension in your opponent. The reward is one of the scariest characters to press a button against in the entire game.</p>\n<p>Bryan\'s demanding execution and gameplan can make him difficult to approach for newcomers. He lacks defensive tools and puts the onus on the player to avoid getting pressured. His \"small Tekken\" is weak, and he can struggle against faster characters with better pokes.</p>','<ul><li>Strong counterhit moves and strings (e.g., 3+4, 1,2,1, b+1, f+3) that reward timing and punish aggression</li><li>High damage from combos and mixups, tremendous wall carry</li><li>Can launch punish -14 moves from standing with Jet Upper</li><li>Very strong moves to play keepout (e.g., 3+4, qcb+1, db+4)</li><li>Devastating oki at the wall with taunt and its follow-ups</li><li>Snake Eye moves are incredibly powerful, especially in Heat where they can be used with impunity</li></ul>','<ul><li>One of 4 characters with a bad backdash cancel, on top of needing proper inputs due to backsway</li><li>Poor early standing punishment</li><li>Lacks panic moves</li><li>Awkward hitboxes on some key moves, and Jet Upper being a high is sometimes detrimental</li><li>Requires difficult execution to optimize</li></ul>'),(3,2,'Ryu','https://www.streetfighter.com/6/assets/images/character/ryu/ryu.png','<p><strong>Ever training, this martial artist seeks true strength.</strong> Well-mannered and sincere, Ryu travels the globe in search of worthy opponents. Having overcome the Satsui no Hado, he now seeks yet greater heights.</p>\n<p>Ryu is the definitive Street Fighter character, and not just because he\'s been the protagonist for thirty years. As the original shoto character, Ryu embodies all the meaningful aspects of Street Fighter gameplay in one concise package. Ryu emphasizes a patient playstyle with strong defensive tools.</p><p>While they probably need no introduction, Ryu\'s signature moves are Hadoken and Shoryuken, the original fireball and DP combo. Hadoken is a good projectile with variable speeds and decent reward on hit or block, while Shoryuken is a very useful anti-air uppercut that has utility as a reversal with the OD version. From these two moves, a simple gameplan of \"Hadoken or Shoryuken\" emerges, informing the rest of Ryu\'s gameplan. Ryu pesters his opponents with his long reaching 2MK and 5HP alongside his jabs and Hadoken. When they jump in frustration, Ryu Shoryukens them back out and starts it all over again. While system mechanics have weakened this playstyle in SF6, it still retains effectiveness if Ryu can tap into system mechanics such as Drive Impact and Drive Parry.</p><p>New to Ryu\'s kit are Denjin Charge and Hashogeki. The former allows Ryu to stock a single charge of a resource called Denjin. When Ryu uses certain specials or supers, Denjin is spent to empower them greatly, giving them added utility on block or hit. This particularly makes his fireballs very formidable, as they become faster and beat out other fireballs of the same level. Hashogeki is a combo tool and pressure tool, giving Ryu a new way to end blockstrings or even reset pressure completely. Ryu also has Tatsumaki, an advancing spinning kick that provides corner carry and some projectile invulnerability. When combined with the Drive System, Ryu becomes a highly versatile character who can handle any situation.</p>\n<p>Ryu\'s only weakness is, ironically, his greatest strength: in his commitment to fundamentals, Ryu completely lacks any major gimmicks outside of Denjin (and that is barely a gimmick unto itself). This can make it somewhat difficult for him to steal rounds and effectively demands that he play to said fundamentals at all times. That said, he is still consistent in almost every aspect, getting good return out of every successful play. He does great damage, has good okizeme off of most combo routes, and his versatile kit ensures he can handle any matchup. Ryu is a formidable character that can easily show you the ropes of Street Fighter while also holding his own beyond that. If you want a fundamentals-oriented character who rewards patient and considerate play, then walk the path of student to master with Ryu.</p>','<ul><li>Jack of All Trade: A kit designed to have an option in every situation</li><li>Forefather of Footsies: Great pokes and special moves for controlling the neutral</li><li>Honed Strikes: Hitting like a freight train, especially when loaded with resources</li><li>Enforcer of \"Honesty\": Lots of ways to dissuade or encourage mashing with pressure resets, frame traps, drive chip, etc.</li></ul>','<ul><li>Master of None: Not having an explicit niche</li><li>Upfront: Lacking heavily in gimmicks or knowledge checks—it\'s all on you, all of the time</li><li>Bonus Resource: Having to manage an additional resource in Denjin Charge</li></ul>');
/*!40000 ALTER TABLE `fightingcharacter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fightinggames`
--

DROP TABLE IF EXISTS `fightinggames`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fightinggames` (
  `fightingGameId` int NOT NULL AUTO_INCREMENT,
  `fightingGameTitle` varchar(30) NOT NULL,
  `fightingGameLogo` varchar(255) NOT NULL,
  PRIMARY KEY (`fightingGameId`),
  UNIQUE KEY `FightingGameID_UNIQUE` (`fightingGameId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fightinggames`
--

LOCK TABLES `fightinggames` WRITE;
/*!40000 ALTER TABLE `fightinggames` DISABLE KEYS */;
INSERT INTO `fightinggames` VALUES (1,'Tekken 8','https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/apps/1778820/3ffacb2d80bbe1d77f006ce9244db1fc75ee7759.ico'),(2,'Street Fighter 6','https://pbs.twimg.com/media/FivwyqpXkAI2wXe.png');
/*!40000 ALTER TABLE `fightinggames` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `glossaryterms`
--

DROP TABLE IF EXISTS `glossaryterms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `glossaryterms` (
  `termId` int NOT NULL AUTO_INCREMENT,
  `termName` varchar(50) NOT NULL,
  `termDescription` varchar(4096) DEFAULT NULL,
  `termLogoUrl` varchar(255) DEFAULT NULL,
  `termTopic` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`termId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `glossaryterms`
--

LOCK TABLES `glossaryterms` WRITE;
/*!40000 ALTER TABLE `glossaryterms` DISABLE KEYS */;
INSERT INTO `glossaryterms` VALUES (1,'Abare','<p>Attacking while you are at negative frame advantage. Pronounced ah-BAR-ray, at least by English speakers. Normally attacking while your opponent is plus is a bad idea, since if they press their fastest attack, they\'re going to win. But... sometimes opponents don\'t press their fastest attack! Maybe they want to stretch their advantage a little too far and, say, take extra time to walk up and throw. If you abare in these situations, you\'ll probably land some hits.</p>\n   <p>Just be careful, though. There\'s always some risk that your opponent will just attack quickly and counter hit you. Abare is very closely tied to the concept of turns, and was first brought over as a loan word from Virtua Fighter. In fact, VF has a related concept called moral, which is kind of the opposite of abare.</p>',NULL,'all'),(2,'Blue Spark','<p>An enhanced version of certain regular Tekken moves, done by performing the move with more difficult execution. What that means is unique to each move; for some moves you must perform the input as a just frame, while others you must do the move\'s motion incredibly fast or add extra directional inputs over and above the default command. If you perform the more difficult execution correctly, your character will emit a blue visual effect from their body, hence the name <em>\"blue spark\"</em>.</p>\n<p>Not very many moves have a blue spark version, but you\'ll get additional properties like more damage, a higher launch, better frame advantage, or other move-specific benefits when you do perform it. Note that an Electric, while a move with harder execution than its default version, is kinda classed as its own thing and is not called a blue spark.</p>','https://discord.do/wp-content/uploads/2023/08/TEKKEN-OFFICIAL.jpg','tekken'),(3,'Heat','<p>A Tekken 8 system that is available to power up a player\'s character once per round. While in Heat, you will deal chip damage with all your attacks (a first for the Tekken series!) and some of your character\'s moves will be enhanced in a unique way.</p>\n    <p>You can enter Heat in two different ways. First, you can use a Heat Engager, which is just one of your normal moves that has been specially marked by the developers. The first time one of these moves hits in a round, you will enter Heat instantly and sprint towards your opponent for more pressure. You\'ll get the full 15 seconds of Heat time this way. Second, you can use a Heat Burst, a universal attack done by pressing the 2 and 3 attacks together. You will perform a safe armored mid with a bit of a cinematic slowdown, but your Heat timer will have only 10 seconds instead of the normal 15.</p>\n    <p>Your Heat will expire when the timer runs out (and the timer will slow down while you\'re attacking, allowing for more Heat time), but you can also manually end your Heat in two ways. The first way is by using a Heat Smash, a powerful attack very similar to Tekken 7\'s Rage Drive. The second way is by using a Heat Dash, letting you dash cancel any of your Heat Engagers for more pressure or combo extensions. In either case, all your remaining Heat time is instantly lost and you go back to fighting normally, and you\'ll have to wait until the next round to activate Heat again. Heat is a powerful system in Tekken 8 and you\'re likely to see each character use it every round.</p>','https://discord.do/wp-content/uploads/2023/08/TEKKEN-OFFICIAL.jpg','tekken'),(4,'Drive Impact','<p>A special green-colored dash in Street Fighter 6 that has several important roles on offense. Often abbreviated to <em>\"DR\"</em>. To execute a drive rush, first do a drive parry by holding MP+MK, then tap forward twice like a normal dash. This will cost you 1 total drive bar to use; you might hear this called <em>\"parry rush\"</em> or <em>\"raw drive rush\"</em>. Alternatively, you can cancel any cancelable normal directly into drive rush by simply pressing forward twice, no drive parry necessary (you can also tap MP+MK by itself when the normal connects as an alternate command). This more powerful technique will cost you 3 drive bars, and might be called a <em>\"drive rush cancel\"</em>.</p>\n    <p>You can attack very quickly once your drive rush has started, and any normal attack you do while rushing will deal 4 extra frames of both hit stun and block stun, giving drive rush lots of utility to extend combos or apply block string pressure. In addition, you will slide along the ground with a bit of added momentum, so drive rushing into a normal attack is a great way to close the distance or attack from very far away. You\'ll likely find that drive rush is the most common way you\'ll spend drive meter in SF6.</p>','https://ssb.wiki.gallery/images/8/84/StreetFighterSymbol.svg','streetfighter'),(5,'Flash Kick','An invincible charge move made famous from Guile in Street Fighter. Hold down, or down-back, for about a second and then hit up plus a kick button to fly into the air foot first. It\'s a very common reversal and anti-air, but because it\'s a charge move, it needs more planning to use than a dragon punch. The term \"flash kick\" itself extends into other games too, as it\'s common to use it to describe any down-up charge move that can be used in this way.','https://ssb.wiki.gallery/images/8/84/StreetFighterSymbol.svg','streetfighter');
/*!40000 ALTER TABLE `glossaryterms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movetags`
--

DROP TABLE IF EXISTS `movetags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movetags` (
  `CharacterMove_characterMoveId` int NOT NULL,
  `Tags_tagId` int NOT NULL,
  `CharacterMove_FightingCharacter_fightingCharacterId` int NOT NULL,
  `CharacterMove_FightingCharacter_FightingGames_fightingGameId` int NOT NULL,
  KEY `fk_MoveTags_CharacterMove1_idx` (`CharacterMove_characterMoveId`,`CharacterMove_FightingCharacter_fightingCharacterId`,`CharacterMove_FightingCharacter_FightingGames_fightingGameId`),
  KEY `fk_MoveTags_Tags1_idx` (`Tags_tagId`),
  CONSTRAINT `fk_MoveTags_CharacterMove1` FOREIGN KEY (`CharacterMove_characterMoveId`, `CharacterMove_FightingCharacter_fightingCharacterId`, `CharacterMove_FightingCharacter_FightingGames_fightingGameId`) REFERENCES `charactermove` (`characterMoveId`, `FightingCharacter_fightingCharacterId`, `FightingCharacter_FightingGames_fightingGameId`),
  CONSTRAINT `fk_MoveTags_Tags1` FOREIGN KEY (`Tags_tagId`) REFERENCES `tags` (`tagId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movetags`
--

LOCK TABLES `movetags` WRITE;
/*!40000 ALTER TABLE `movetags` DISABLE KEYS */;
INSERT INTO `movetags` VALUES (1,1,1,1),(1,3,1,1),(4,1,2,1),(5,2,2,1);
/*!40000 ALTER TABLE `movetags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `tagId` int NOT NULL,
  `tagName` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`tagId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'Counter-Hit Launcher'),(2,'Launcher'),(3,'Enters Stance');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-19 23:24:11
