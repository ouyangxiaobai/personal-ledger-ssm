CREATE TABLE `admin` (
  `aid` int(11) NOT NULL AUTO_INCREMENT,
  `adminname` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`aid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `budget` (
  `wid` int(11) NOT NULL AUTO_INCREMENT,
  `wtime` varchar(20) DEFAULT NULL,
  `wnum` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`wid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

CREATE TABLE `memorandum` (
  `mid` int(11) NOT NULL AUTO_INCREMENT,
  `recordTime` varchar(50) DEFAULT NULL,
  `thingPath` varchar(200) DEFAULT NULL,
  `topFont` varchar(100) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`mid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `news` (
  `nid` int(11) NOT NULL AUTO_INCREMENT,
  `nTitle` varchar(100) DEFAULT NULL,
  `author` varchar(50) DEFAULT NULL,
  `keyword` varchar(50) DEFAULT NULL,
  `visitCount` int(11) DEFAULT NULL,
  `recordTime` varchar(20) DEFAULT NULL,
  `nContent` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`nid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `shouzhi_category` (
  `szcid` int(11) NOT NULL AUTO_INCREMENT,
  `parent_category` varchar(20) DEFAULT NULL,
  `son_category` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`szcid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `shouzhi_record` (
  `szrid` int(11) NOT NULL AUTO_INCREMENT,
  `szr_num` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `szr_date` varchar(20) DEFAULT NULL,
  `szr_comment` varchar(100) DEFAULT NULL,
  `shouzhiCategory` varchar(50) DEFAULT NULL,
  `shouzhi_category_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`szrid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

CREATE TABLE `user` (
  `uid` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(20) DEFAULT NULL,
  `password` varchar(20) DEFAULT NULL,
  `sex` varchar(5) DEFAULT NULL,
  `email` varchar(20) DEFAULT NULL,
  `phone` varchar(11) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `wid` varchar(20) DEFAULT NULL,
  `wish` varchar(500) DEFAULT NULL,
  `wnum` varchar(20) DEFAULT NULL,
  `wdate` varchar(20) DEFAULT NULL,
  `state` varchar(20) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;