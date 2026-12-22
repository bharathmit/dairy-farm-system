package com.dairyfarm.config;

import java.time.Clock;

import org.springframework.boot.validation.autoconfigure.ValidationConfigurationCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.dairyfarm.farm.FarmService;

/** "Not in the future" checks use the farm's date; servers run on UTC, 5.5 hours behind. */
@Configuration
public class ValidationConfig {

    @Bean
    ValidationConfigurationCustomizer farmClock() {
        return configuration -> configuration.clockProvider(() -> Clock.system(FarmService.FARM_ZONE));
    }
}
