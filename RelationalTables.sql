CREATE TABLE `SchoolType` (
  `school_type_id` integer PRIMARY KEY,
  `school_type_name` varchar(255)
);

CREATE TABLE `Nature` (
  `nature_id` integer PRIMARY KEY,
  `nature_name` varchar(255)
);

CREATE TABLE `Session` (
  `session_id` integer PRIMARY KEY,
  `session_name` varchar(255)
);

CREATE TABLE `MainLevel` (
  `main_level_id` integer PRIMARY KEY,
  `main_level_name` varchar(255)
);

CREATE TABLE `DGPArea` (
  `dgp_area_id` integer PRIMARY KEY,
  `dgp_area_name` varchar(255)
);

CREATE TABLE `Zone` (
  `zone_id` integer PRIMARY KEY,
  `zone_name` varchar(255)
);

CREATE TABLE `School` (
  `school_id` integer PRIMARY KEY,
  `school_name` varchar(255),
  `session_id` integer,
  `nature_id` integer,
  `school_type_id` integer,
  `main_level_id` integer,
  `address_id` integer
);

CREATE TABLE `Address` (
  `address_id` integer PRIMARY KEY,
  `address_name` varchar(255),
  `address_postal` varchar(255),
  `zone_id` integer,
  `dgp_area_id` integer
);

CREATE TABLE `BusService` (
  `bus_service_id` integer PRIMARY KEY,
  `bus_service_name` varchar(255)
);

CREATE TABLE `MRTStation` (
  `mrt_station_id` integer PRIMARY KEY,
  `mrt_station_name` varchar(255)
);

CREATE TABLE `Staff` (
  `staff_id` integer PRIMARY KEY,
  `school_id` integer,
  `staff_name` varchar(255),
  `staff_role_id` integer
);

CREATE TABLE `StaffRole` (
  `staff_role_id` integer PRIMARY KEY,
  `staff_role_name` varchar(255)
);

CREATE TABLE `Niche` (
  `niche_id` integer PRIMARY KEY,
  `niche_name` varchar(255)
);

CREATE TABLE `SchoolNiches` (
  `school_id` integer,
  `niche_id` integer,
  PRIMARY KEY (`school_id`, `niche_id`)
);

CREATE TABLE `SchoolBusService` (
  `school_id` integer,
  `bus_id` integer,
  PRIMARY KEY (`school_id`, `bus_id`)
);

CREATE TABLE `SchoolMRTStation` (
  `school_id` integer,
  `mrt_id` integer,
  PRIMARY KEY (`school_id`, `mrt_id`)
);

ALTER TABLE `SchoolType` ADD FOREIGN KEY (`school_type_id`) REFERENCES `School` (`school_type_id`);

ALTER TABLE `MainLevel` ADD FOREIGN KEY (`main_level_id`) REFERENCES `School` (`main_level_id`);

ALTER TABLE `Nature` ADD FOREIGN KEY (`nature_id`) REFERENCES `School` (`nature_id`);

ALTER TABLE `Session` ADD FOREIGN KEY (`session_id`) REFERENCES `School` (`session_id`);

ALTER TABLE `Address` ADD FOREIGN KEY (`address_id`) REFERENCES `School` (`address_id`);

ALTER TABLE `Zone` ADD FOREIGN KEY (`zone_id`) REFERENCES `Address` (`zone_id`);

ALTER TABLE `DGPArea` ADD FOREIGN KEY (`dgp_area_id`) REFERENCES `Address` (`dgp_area_id`);

ALTER TABLE `SchoolMRTStation` ADD FOREIGN KEY (`school_id`) REFERENCES `School` (`school_id`);

ALTER TABLE `SchoolMRTStation` ADD FOREIGN KEY (`mrt_id`) REFERENCES `MRTStation` (`mrt_station_id`);

ALTER TABLE `SchoolBusService` ADD FOREIGN KEY (`school_id`) REFERENCES `School` (`school_id`);

ALTER TABLE `SchoolBusService` ADD FOREIGN KEY (`bus_id`) REFERENCES `BusService` (`bus_service_id`);

ALTER TABLE `SchoolNiches` ADD FOREIGN KEY (`school_id`) REFERENCES `School` (`school_id`);

ALTER TABLE `SchoolNiches` ADD FOREIGN KEY (`niche_id`) REFERENCES `Niche` (`niche_id`);

ALTER TABLE `Staff` ADD FOREIGN KEY (`school_id`) REFERENCES `School` (`school_id`);

ALTER TABLE `StaffRole` ADD FOREIGN KEY (`staff_role_id`) REFERENCES `Staff` (`staff_role_id`);
