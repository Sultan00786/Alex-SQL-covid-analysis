use Covid
--select * from CovidDeaths
--where continent is not null
--order by 3,4

--select 
--	location,
--	date,
--	total_cases,
--	new_cases,
--	total_deaths,
--	population
--from CovidDeaths
--where continent is not null
--order by 1,2

-- Total cases VS Total deaths
--select 
--	location,
--	date,
--	total_cases,
--	total_deaths,
--	((total_deaths*1.0)/total_cases)*100 as death_rate_percentage
--from CovidDeaths
--where continent is not null
--order by 1,2


-- Total cases VS Population
--select 
--	location,
--	date,
--	population,
--	total_cases,
--	((total_cases*1.0)/population)*100 as infection_rate_percentage
--from CovidDeaths
--where continent is not null
--order by 1,2


-- Looking contries with highest infection rate
--select 
--	location,
--	population,
--	MAX(total_cases) as total_cases,
--	MAX(((total_cases*1.0)/population)*100) as infection_rate_percentage
--from CovidDeaths
--where continent is not null
--group by location, population
--order by 4 desc


-- Highest death rate per population
--select 
--	location,
--	population,
--	MAX(total_deaths) as total_deaths,
--	MAX((total_deaths*1.0)/population)*100 as death_rate_percentage
--from CovidDeaths
--where continent is not null
--group by location, population
--order by 4 desc



-- Now let's break down thing by continent

-- Highest death count per continent
--select 
--	continent,
--	MAX(total_deaths) as total_deaths
--from CovidDeaths
--where continent is not null
--group by continent
--order by 2 desc




-- global numbers

-- death vs cases at global level
--select
--	date,
--	SUM(new_cases) as total_cases,
--	SUM(new_deaths) as total_deaths,
--	-- (SUM(new_deaths)*1.0)/SUM(new_cases)*100 
--	-- above select clouse will give divide by zero error if new_cases is 0, so we need to handle that
--	case
--		when SUM(new_cases) = 0 then 0
--		else (SUM(new_deaths)*1.0)/SUM(new_cases)*100
--	end as death_rate_percentage
--from CovidDeaths
--group by date
--order by 1




--select top(4) *
--from CovidDeaths dea

--select top(4) *
--from CovidVaccinations dea

--select *
--from CovidDeaths dea
--join CovidVaccinations vac
--on dea.date = vac.date and dea.location = vac.location



-- population vs vaccination rate
select 
	dea.continent,
	dea.location,
	dea.date,
	dea.population,
	vac.new_vaccinations,
	SUM(convert(int,vac.new_vaccinations)) 
		over(
			partition by dea.location
			order by dea.location, dea.date
		) as total_vaccinations
from CovidDeaths dea
join CovidVaccinations vac
on dea.date = vac.date and dea.location = vac.location
where dea.continent is not null
order by 2,3



