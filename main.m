clc;
clear;
close all;

%% PROJECT 2: BACTERIAL POPULATION GROWTH
% Discrete Logistic Growth Model

%% INITIAL PARAMETERS

N0 = 100;
r = 0.3;
K = 5000;
hours = 48;

time = 0:hours;


%% PART 1: POPULATION SIMULATION

disp('PART 1: Population Simulation');

population = logisticGrowth(N0, r, K, hours);

results = table(time', population', ...
    'VariableNames', {'Hour', 'Population'});

disp(results);

figure;
plot(time, population, 'b-', 'LineWidth', 2);

title('Bacterial Population Growth');
xlabel('Time (Hours)');
ylabel('Population (Cells)');
grid on;


%% PART 2: TIME TO REACH 90% OF CARRYING CAPACITY

disp('PART 2: Time to Reach 90% Capacity');

targetPopulation = 0.9 * K;

reachedIndex = find(population >= targetPopulation, 1, 'first');

fprintf('Target population: %.0f cells\n', targetPopulation);

if isempty(reachedIndex)

    disp('Population does not reach 90% within 48 hours.');

else

    reachedHour = reachedIndex - 1;

    fprintf('First reached at hour: %d\n', reachedHour);

end


%% PART 3: COMPARE THREE DIFFERENT GROWTH RATES

disp('PART 3: Growth Rate Comparison');

growthRates = [0.1, 0.3, 0.6];

lineStyles = {'r-', 'b--', 'g-.'};

figure;
hold on;

for i = 1:length(growthRates)

    currentRate = growthRates(i);

    currentPopulation = logisticGrowth( ...
        N0, currentRate, K, hours);

    plot(time, currentPopulation, lineStyles{i}, ...
        'LineWidth', 2);

end

title('Population Growth with Different Growth Rates');
xlabel('Time (Hours)');
ylabel('Population (Cells)');

legend('r = 0.1', 'r = 0.3', 'r = 0.6', ...
    'Location', 'southeast');

grid on;
hold off;


%% PART 4: FOOD REDUCTION AT HOUR 24

disp('PART 4: Population Growth After Food Reduction');

originalCapacity = 5000;
reducedCapacity = 2500;

populationReducedFood = zeros(1, hours + 1);

populationReducedFood(1) = N0;

for t = 1:hours

    % Carrying capacity changes after hour 24
    if t <= 24

        currentCapacity = originalCapacity;

    else

        currentCapacity = reducedCapacity;

    end

    % Calculate the next population
    populationReducedFood(t + 1) = ...
        populationReducedFood(t) + ...
        r * populationReducedFood(t) * ...
        (1 - populationReducedFood(t) / currentCapacity);

end

figure;
hold on;

plot(time, population, 'b-', 'LineWidth', 2);

plot(time, populationReducedFood, 'r--', ...
    'LineWidth', 2);

plot([24 24], [0 originalCapacity], ...
    'k:', 'LineWidth', 1.5);

title('Population Growth Before and After Food Reduction');
xlabel('Time (Hours)');
ylabel('Population (Cells)');

legend('Constant Food Supply', ...
    'Reduced Food Supply', ...
    'Food Reduction at Hour 24', ...
    'Location', 'southeast');

grid on;
hold off;


%% PART 5: FINAL RESULTS

disp('PART 5: Final Results');

fprintf('Initial population: %.2f cells\n', N0);

fprintf('Final population (constant capacity): %.2f cells\n', ...
    population(end));

fprintf('Final population (reduced capacity): %.2f cells\n', ...
    populationReducedFood(end));

fprintf('Original carrying capacity: %.2f cells\n', ...
    originalCapacity);

fprintf('Reduced carrying capacity: %.2f cells\n', ...
    reducedCapacity);


%% PART 6: COMPARE TIME TO REACH 90% FOR EACH GROWTH RATE

disp('PART 6: Growth Rate Comparison');

ratesForComparison = [0.1, 0.3, 0.6];

initialPopulation6 = 100;
capacity6 = 5000;
target6 = 0.9 * capacity6;
maximumHours6 = 48;

for i = 1:length(ratesForComparison)

    currentRate6 = ratesForComparison(i);

    % Calculate a separate population vector for each rate
    population6 = logisticGrowth( ...
        initialPopulation6, currentRate6, ...
        capacity6, maximumHours6);

    % Find the first hour when population reaches the target
    reachedIndex6 = find(population6 >= target6, 1, 'first');

    if isempty(reachedIndex6)

        fprintf('r = %.1f: Does not reach 90%% within 48 hours\n', ...
            currentRate6);

    else

        % Population vector starts at hour 0
        reachedHour6 = reachedIndex6 - 1;

        fprintf('r = %.1f: Reaches 90%% capacity at hour %d\n', ...
            currentRate6, reachedHour6);

        fprintf('Population at that hour: %.2f cells\n', ...
            population6(reachedIndex6));

    end

end


%% LOCAL FUNCTION: LOGISTIC POPULATION GROWTH

function population = logisticGrowth(N0, r, K, hours)

    % Create population vector
    population = zeros(1, hours + 1);

    % Set initial population
    population(1) = N0;

    % Apply the discrete logistic growth equation
    for t = 1:hours

        population(t + 1) = population(t) + ...
            r * population(t) * ...
            (1 - population(t) / K);

    end

end
