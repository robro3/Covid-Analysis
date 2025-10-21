-- Total Deaths Vs Toatl Cases

select top 100 location, date, total_cases, total_deaths, (CAST(total_deaths AS FLOAT) / NULLIF(total_cases, 0)) * 100 AS death_percent
from Covid_Deaths
where location like '%India%'
order by 3 desc;


-- Total Cases Vs Population

select top 100 location, population, total_cases, (CAST(total_cases AS FLOAT) / NULLIF(population, 0)) * 100 AS infection_percent
from Covid_Deaths
order by 1,2



-- Highest infection rate

select top 100 location, population, max(total_cases) as highest_infection_count, max((CAST(total_cases AS FLOAT) / NULLIF(population, 0))) * 100 AS infection_percent
from Covid_Deaths
GROUP BY location, population
order by infection_percent desc


-- Showing countries with high death count

select top 100 location, max(cast(total_deaths as int)) as total_death_count
from Covid_Deaths
where continent is not null
GROUP BY location
order by total_death_count desc


-- Death Count as per continents


select top 100 location, max(cast(total_deaths as int)) as total_death_count
from Covid_Deaths
where continent is null
GROUP BY location
order by total_death_count desc


-- Global Numbers

select  sum(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths, SUM(cast(new_deaths as float)) / sum(cast(new_cases as float)) * 100 as death_percent
from Covid_Deaths
where continent is not null


--Population vs vaccinations

with cte ( continent, location, date, population, new_vaccinations, total_vaccinations)
as
(
select top 100 d.continent, d.location, d.date, d.population, v.new_vaccinations, sum(cast(v.new_vaccinations as int)) over (partition by d.location order by d.location, d.date) as total_vaccinations
from Covid_Deaths d
join Covid_Vaccinations v on d.date= v.date
and d.location = v.location
where d.continent is not null
order by total_vaccinations desc
)
select *, (cast(total_vaccinations as float) / population) *100 as vaccinated_percent
from cte





