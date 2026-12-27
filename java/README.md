# appliance-cost for Java

Energy use and running cost of home appliances per day, week, month and year, and payback time. No dependencies. Java 11 or newer.

```xml
<dependency>
  <groupId>io.github.ello-lithuania</groupId>
  <artifactId>appliance-cost</artifactId>
  <version>1.0.0</version>
</dependency>
```

```java
import lt.buiciai.appliancecost.ApplianceCost;

double kwh = ApplianceCost.energyKwh(2000, 1.5); // 3 kWh a day
ApplianceCost.Summary cost = ApplianceCost.summary(kwh, 0.25);
cost.year().cost(); // 273.75
```

Impossible values throw an `IllegalArgumentException`. Run the tests with `mvn verify`.

Made by [buiciai.lt](https://buiciai.lt/). MIT licence.
