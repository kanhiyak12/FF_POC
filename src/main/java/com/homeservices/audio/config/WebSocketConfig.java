package com.homeservices.audio.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Configuration;
import org.springframework.messaging.simp.config.MessageBrokerRegistry;
import org.springframework.messaging.simp.stomp.StompHeaderAccessor;
import org.springframework.messaging.support.ChannelInterceptor;
import org.springframework.messaging.support.MessageHeaderAccessor;
import org.springframework.web.socket.config.annotation.EnableWebSocketMessageBroker;
import org.springframework.web.socket.config.annotation.StompEndpointRegistry;
import org.springframework.web.socket.config.annotation.WebSocketMessageBrokerConfigurer;
import org.springframework.web.socket.config.annotation.WebSocketTransportRegistration;

@Configuration
@EnableWebSocketMessageBroker
@Slf4j
public class WebSocketConfig implements WebSocketMessageBrokerConfigurer {

    @Override
    public void configureMessageBroker(MessageBrokerRegistry config) {
        config.enableSimpleBroker("/socket/topic");
        config.setApplicationDestinationPrefixes("/app");
    }

    @Override
    public void registerStompEndpoints(StompEndpointRegistry registry) {
        registry.addEndpoint("/socket/audio-stream").setAllowedOriginPatterns("*").withSockJS();
//                .setStreamBytesLimit(5 * 1024 * 1024);
    }

    @Override
    public void configureWebSocketTransport(WebSocketTransportRegistration registration) {
        // Set max message size for both text and binary messages
        registration.setMessageSizeLimit(5 * 1024 * 1024);  // 64KB max size
        registration.setSendBufferSizeLimit(5 * 1024 * 1024);  // 512KB buffer size
        registration.setSendTimeLimit(40_000);  // Set time limit for sending a message
    }

    @Override
    public void configureClientInboundChannel(org.springframework.messaging.simp.config.ChannelRegistration registration) {
        registration.interceptors(new ChannelInterceptor() {
            @Override
            public org.springframework.messaging.Message<?> preSend(org.springframework.messaging.Message<?> message, org.springframework.messaging.MessageChannel channel) {
                StompHeaderAccessor accessor =
                        MessageHeaderAccessor.getAccessor(message, StompHeaderAccessor.class);

                if (accessor != null) {
                    switch (accessor.getCommand()) {
                        case CONNECT:
                            log.info("New WebSocket connection established: SessionId={}", accessor.getSessionId());
                            break;
                        case DISCONNECT:
                            log.info("WebSocket connection cxlosed: SessionId={}", accessor.getSessionId());
                            break;
                        case SUBSCRIBE:
                            log.info("Client subscribed: SessionId={}, Destination={}", accessor.getSessionId(), accessor.getDestination());
                            break;
                        case SEND:
                            log.info("Message sent: SessionId={}, Destination={}, Payload={}",
                                    accessor.getSessionId(),
                                    accessor.getDestination(),
                                    new String((byte[]) message.getPayload()));  // Adjust if payload is not a byte array
                            break;
                        default:
                            break;
                    }
                }
                return message;
            }
        });
    }
}
