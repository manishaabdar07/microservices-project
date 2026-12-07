package com.api.gateway.filter;

import io.micrometer.tracing.Span;
import io.micrometer.tracing.Tracer;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

/**
 * Adds the current trace ID to every response as "x-trace-id", so a caller can
 * search for it in Kibana (trace.id : "<value>").
 *
 * This gateway runs on Spring Cloud Gateway Server WebMVC (servlet), so this is a
 * servlet filter; GlobalFilter / ServerWebExchange only exist in the reactive gateway.
 *
 * Order: Spring's ServerHttpObservationFilter (which starts the trace) runs at
 * HIGHEST_PRECEDENCE + 1, and Spring Security at -100. Running at
 * HIGHEST_PRECEDENCE + 2 means the span already exists, and the header is also
 * set on responses that Security rejects (401).
 */
@RequiredArgsConstructor
@Component
@Order(Ordered.HIGHEST_PRECEDENCE + 2)
public class TraceIdFilter extends OncePerRequestFilter {

    private static final String TRACE_ID_HEADER = "x-trace-id";

    private final Tracer tracer;

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain chain) throws ServletException, IOException {
        Span span = tracer.currentSpan();
        if (span != null) {
            response.setHeader(TRACE_ID_HEADER, span.context().traceId());
        }
        chain.doFilter(request, response);
    }
}
