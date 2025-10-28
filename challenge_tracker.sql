use challenge_tracker;

/* ---------------------------------------------------------
drop table if exists tracker;
create table tracker
(
	date DATE NOT NULL,
	challenge_day INT NOT NULL,
	success_rate FLOAT NOT NULL
);
INSERT INTO dbo.tracker (date, challenge_day, success_rate)
VALUES ('10-14-2025', 1, 100),
	('10-15-2025', 2, 100),
	('10-16-2025', 3, 100),
	('10-17-2025', 4, 100),
	('10-18-2025', 5, 100),
	('10-19-2025', 6, 100),
	('10-20-2025', 7, 100),
	('10-21-2025', 8, 100);
GO
-----------------------------------------------------------*/

DECLARE @firstDay DATE;
SET @firstDay = '10-14-2025';
DECLARE @today DATE;
SET @today = GETDATE();
DECLARE @challengeDay INT;
SET @challengeDay = DATEDIFF(day, @firstDay,GETDATE())+1
DECLARE @total FLOAT
SET @total = (SELECT COUNT(*) FROM dbo.tracker)
DECLARE @percentage FLOAT;
SET @percentage = ROUND((@total + 1)/@challengeDay*100,2)

SELECT 
	@today AS today,
	@challengeDay challenge_day,
	@percentage AS success_rate;

INSERT INTO dbo.tracker (date, challenge_day, success_rate)
VALUES
	(@today, @challengeDay, @percentage);

SELECT *
FROM dbo.tracker
ORDER BY date DESC;
GO