--
-- PostgreSQL database cluster dump
--

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE citizix_user;
ALTER ROLE citizix_user WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:8bosjrBSGL22HZYX/B6wOQ==$Cic+7IN84xFYNnx0NyCFpKz3H8vjtXen+JF5Ac04cGs=:+YXrK+6D/X0aIRctsMX34IdlAZ9Ei1NOQoU54b7wv84=';

--
-- User Configurations
--








--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

-- Dumped from database version 16.2 (Debian 16.2-1.pgdg120+2)
-- Dumped by pg_dump version 16.2 (Debian 16.2-1.pgdg120+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

--
-- Database "citizix_db" dump
--

--
-- PostgreSQL database dump
--

-- Dumped from database version 16.2 (Debian 16.2-1.pgdg120+2)
-- Dumped by pg_dump version 16.2 (Debian 16.2-1.pgdg120+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: citizix_db; Type: DATABASE; Schema: -; Owner: citizix_user
--

CREATE DATABASE citizix_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE citizix_db OWNER TO citizix_user;

\connect citizix_db

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: invoice_db; Type: SCHEMA; Schema: -; Owner: citizix_user
--

CREATE SCHEMA invoice_db;


ALTER SCHEMA invoice_db OWNER TO citizix_user;

--
-- Name: user_db; Type: SCHEMA; Schema: -; Owner: citizix_user
--

CREATE SCHEMA user_db;


ALTER SCHEMA user_db OWNER TO citizix_user;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: flyway_schema_history; Type: TABLE; Schema: invoice_db; Owner: citizix_user
--

CREATE TABLE invoice_db.flyway_schema_history (
    installed_rank integer NOT NULL,
    version character varying(50),
    description character varying(200) NOT NULL,
    type character varying(20) NOT NULL,
    script character varying(1000) NOT NULL,
    checksum integer,
    installed_by character varying(100) NOT NULL,
    installed_on timestamp without time zone DEFAULT now() NOT NULL,
    execution_time integer NOT NULL,
    success boolean NOT NULL
);


ALTER TABLE invoice_db.flyway_schema_history OWNER TO citizix_user;

--
-- Name: invoice; Type: TABLE; Schema: invoice_db; Owner: citizix_user
--

CREATE TABLE invoice_db.invoice (
    invoice_id character varying(200) NOT NULL,
    user_id character varying(200) NOT NULL,
    invoice_number character varying(500) NOT NULL,
    product_ids text NOT NULL,
    create_time timestamp without time zone NOT NULL,
    updated_time timestamp without time zone NOT NULL
);


ALTER TABLE invoice_db.invoice OWNER TO citizix_user;

--
-- Name: admin_event_entity; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.admin_event_entity (
    id character varying(36) NOT NULL,
    admin_event_time bigint,
    realm_id character varying(255),
    operation_type character varying(255),
    auth_realm_id character varying(255),
    auth_client_id character varying(255),
    auth_user_id character varying(255),
    ip_address character varying(255),
    resource_path character varying(2550),
    representation text,
    error character varying(255),
    resource_type character varying(64),
    details_json text
);


ALTER TABLE public.admin_event_entity OWNER TO citizix_user;

--
-- Name: associated_policy; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.associated_policy (
    policy_id character varying(36) NOT NULL,
    associated_policy_id character varying(36) NOT NULL
);


ALTER TABLE public.associated_policy OWNER TO citizix_user;

--
-- Name: authentication_execution; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.authentication_execution (
    id character varying(36) NOT NULL,
    alias character varying(255),
    authenticator character varying(36),
    realm_id character varying(36),
    flow_id character varying(36),
    requirement integer,
    priority integer,
    authenticator_flow boolean DEFAULT false NOT NULL,
    auth_flow_id character varying(36),
    auth_config character varying(36)
);


ALTER TABLE public.authentication_execution OWNER TO citizix_user;

--
-- Name: authentication_flow; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.authentication_flow (
    id character varying(36) NOT NULL,
    alias character varying(255),
    description character varying(255),
    realm_id character varying(36),
    provider_id character varying(36) DEFAULT 'basic-flow'::character varying NOT NULL,
    top_level boolean DEFAULT false NOT NULL,
    built_in boolean DEFAULT false NOT NULL
);


ALTER TABLE public.authentication_flow OWNER TO citizix_user;

--
-- Name: authenticator_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.authenticator_config (
    id character varying(36) NOT NULL,
    alias character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.authenticator_config OWNER TO citizix_user;

--
-- Name: authenticator_config_entry; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.authenticator_config_entry (
    authenticator_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.authenticator_config_entry OWNER TO citizix_user;

--
-- Name: broker_link; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.broker_link (
    identity_provider character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL,
    broker_user_id character varying(255),
    broker_username character varying(255),
    token text,
    user_id character varying(255) NOT NULL
);


ALTER TABLE public.broker_link OWNER TO citizix_user;

--
-- Name: client; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client (
    id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    full_scope_allowed boolean DEFAULT false NOT NULL,
    client_id character varying(255),
    not_before integer,
    public_client boolean DEFAULT false NOT NULL,
    secret character varying(255),
    base_url character varying(255),
    bearer_only boolean DEFAULT false NOT NULL,
    management_url character varying(255),
    surrogate_auth_required boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    protocol character varying(255),
    node_rereg_timeout integer DEFAULT 0,
    frontchannel_logout boolean DEFAULT false NOT NULL,
    consent_required boolean DEFAULT false NOT NULL,
    name character varying(255),
    service_accounts_enabled boolean DEFAULT false NOT NULL,
    client_authenticator_type character varying(255),
    root_url character varying(255),
    description character varying(255),
    registration_token character varying(255),
    standard_flow_enabled boolean DEFAULT true NOT NULL,
    implicit_flow_enabled boolean DEFAULT false NOT NULL,
    direct_access_grants_enabled boolean DEFAULT false NOT NULL,
    always_display_in_console boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client OWNER TO citizix_user;

--
-- Name: client_attributes; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_attributes (
    client_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.client_attributes OWNER TO citizix_user;

--
-- Name: client_auth_flow_bindings; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_auth_flow_bindings (
    client_id character varying(36) NOT NULL,
    flow_id character varying(36),
    binding_name character varying(255) NOT NULL
);


ALTER TABLE public.client_auth_flow_bindings OWNER TO citizix_user;

--
-- Name: client_initial_access; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_initial_access (
    id character varying(36) NOT NULL,
    realm_id character varying(36) NOT NULL,
    "timestamp" integer,
    expiration integer,
    count integer,
    remaining_count integer
);


ALTER TABLE public.client_initial_access OWNER TO citizix_user;

--
-- Name: client_node_registrations; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_node_registrations (
    client_id character varying(36) NOT NULL,
    value integer,
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_node_registrations OWNER TO citizix_user;

--
-- Name: client_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_scope (
    id character varying(36) NOT NULL,
    name character varying(255),
    realm_id character varying(36),
    description character varying(255),
    protocol character varying(255)
);


ALTER TABLE public.client_scope OWNER TO citizix_user;

--
-- Name: client_scope_attributes; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_scope_attributes (
    scope_id character varying(36) NOT NULL,
    value character varying(2048),
    name character varying(255) NOT NULL
);


ALTER TABLE public.client_scope_attributes OWNER TO citizix_user;

--
-- Name: client_scope_client; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_scope_client (
    client_id character varying(255) NOT NULL,
    scope_id character varying(255) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.client_scope_client OWNER TO citizix_user;

--
-- Name: client_scope_role_mapping; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.client_scope_role_mapping (
    scope_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.client_scope_role_mapping OWNER TO citizix_user;

--
-- Name: component; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.component (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_id character varying(36),
    provider_id character varying(36),
    provider_type character varying(255),
    realm_id character varying(36),
    sub_type character varying(255)
);


ALTER TABLE public.component OWNER TO citizix_user;

--
-- Name: component_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.component_config (
    id character varying(36) NOT NULL,
    component_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.component_config OWNER TO citizix_user;

--
-- Name: composite_role; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.composite_role (
    composite character varying(36) NOT NULL,
    child_role character varying(36) NOT NULL
);


ALTER TABLE public.composite_role OWNER TO citizix_user;

--
-- Name: credential; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    user_id character varying(36),
    created_date bigint,
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.credential OWNER TO citizix_user;

--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


ALTER TABLE public.databasechangelog OWNER TO citizix_user;

--
-- Name: databasechangeloglock; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.databasechangeloglock (
    id integer NOT NULL,
    locked boolean NOT NULL,
    lockgranted timestamp without time zone,
    lockedby character varying(255)
);


ALTER TABLE public.databasechangeloglock OWNER TO citizix_user;

--
-- Name: default_client_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.default_client_scope (
    realm_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL,
    default_scope boolean DEFAULT false NOT NULL
);


ALTER TABLE public.default_client_scope OWNER TO citizix_user;

--
-- Name: event_entity; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.event_entity (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    details_json character varying(2550),
    error character varying(255),
    ip_address character varying(255),
    realm_id character varying(255),
    session_id character varying(255),
    event_time bigint,
    type character varying(255),
    user_id character varying(255),
    details_json_long_value text
);


ALTER TABLE public.event_entity OWNER TO citizix_user;

--
-- Name: fed_user_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_attribute (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    value character varying(2024),
    long_value_hash bytea,
    long_value_hash_lower_case bytea,
    long_value text
);


ALTER TABLE public.fed_user_attribute OWNER TO citizix_user;

--
-- Name: fed_user_consent; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.fed_user_consent OWNER TO citizix_user;

--
-- Name: fed_user_consent_cl_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_consent_cl_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.fed_user_consent_cl_scope OWNER TO citizix_user;

--
-- Name: fed_user_credential; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_credential (
    id character varying(36) NOT NULL,
    salt bytea,
    type character varying(255),
    created_date bigint,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36),
    user_label character varying(255),
    secret_data text,
    credential_data text,
    priority integer
);


ALTER TABLE public.fed_user_credential OWNER TO citizix_user;

--
-- Name: fed_user_group_membership; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_group_membership OWNER TO citizix_user;

--
-- Name: fed_user_required_action; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_required_action (
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_required_action OWNER TO citizix_user;

--
-- Name: fed_user_role_mapping; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.fed_user_role_mapping (
    role_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    storage_provider_id character varying(36)
);


ALTER TABLE public.fed_user_role_mapping OWNER TO citizix_user;

--
-- Name: federated_identity; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.federated_identity (
    identity_provider character varying(255) NOT NULL,
    realm_id character varying(36),
    federated_user_id character varying(255),
    federated_username character varying(255),
    token text,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_identity OWNER TO citizix_user;

--
-- Name: federated_user; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.federated_user (
    id character varying(255) NOT NULL,
    storage_provider_id character varying(255),
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.federated_user OWNER TO citizix_user;

--
-- Name: flyway_schema_history; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.flyway_schema_history (
    installed_rank integer NOT NULL,
    version character varying(50),
    description character varying(200) NOT NULL,
    type character varying(20) NOT NULL,
    script character varying(1000) NOT NULL,
    checksum integer,
    installed_by character varying(100) NOT NULL,
    installed_on timestamp without time zone DEFAULT now() NOT NULL,
    execution_time integer NOT NULL,
    success boolean NOT NULL
);


ALTER TABLE public.flyway_schema_history OWNER TO citizix_user;

--
-- Name: group_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.group_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_attribute OWNER TO citizix_user;

--
-- Name: group_role_mapping; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.group_role_mapping (
    role_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.group_role_mapping OWNER TO citizix_user;

--
-- Name: identity_provider; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.identity_provider (
    internal_id character varying(36) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    provider_alias character varying(255),
    provider_id character varying(255),
    store_token boolean DEFAULT false NOT NULL,
    authenticate_by_default boolean DEFAULT false NOT NULL,
    realm_id character varying(36),
    add_token_role boolean DEFAULT true NOT NULL,
    trust_email boolean DEFAULT false NOT NULL,
    first_broker_login_flow_id character varying(36),
    post_broker_login_flow_id character varying(36),
    provider_display_name character varying(255),
    link_only boolean DEFAULT false NOT NULL,
    organization_id character varying(255),
    hide_on_login boolean DEFAULT false
);


ALTER TABLE public.identity_provider OWNER TO citizix_user;

--
-- Name: identity_provider_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.identity_provider_config (
    identity_provider_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.identity_provider_config OWNER TO citizix_user;

--
-- Name: identity_provider_mapper; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.identity_provider_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    idp_alias character varying(255) NOT NULL,
    idp_mapper_name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.identity_provider_mapper OWNER TO citizix_user;

--
-- Name: idp_mapper_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.idp_mapper_config (
    idp_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.idp_mapper_config OWNER TO citizix_user;

--
-- Name: keycloak_group; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.keycloak_group (
    id character varying(36) NOT NULL,
    name character varying(255),
    parent_group character varying(36) NOT NULL,
    realm_id character varying(36),
    type integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.keycloak_group OWNER TO citizix_user;

--
-- Name: keycloak_role; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.keycloak_role (
    id character varying(36) NOT NULL,
    client_realm_constraint character varying(255),
    client_role boolean DEFAULT false NOT NULL,
    description character varying(255),
    name character varying(255),
    realm_id character varying(255),
    client character varying(36),
    realm character varying(36)
);


ALTER TABLE public.keycloak_role OWNER TO citizix_user;

--
-- Name: migration_model; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.migration_model (
    id character varying(36) NOT NULL,
    version character varying(36),
    update_time bigint DEFAULT 0 NOT NULL
);


ALTER TABLE public.migration_model OWNER TO citizix_user;

--
-- Name: offline_client_session; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.offline_client_session (
    user_session_id character varying(36) NOT NULL,
    client_id character varying(255) NOT NULL,
    offline_flag character varying(4) NOT NULL,
    "timestamp" integer,
    data text,
    client_storage_provider character varying(36) DEFAULT 'local'::character varying NOT NULL,
    external_client_id character varying(255) DEFAULT 'local'::character varying NOT NULL,
    version integer DEFAULT 0
);


ALTER TABLE public.offline_client_session OWNER TO citizix_user;

--
-- Name: offline_user_session; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.offline_user_session (
    user_session_id character varying(36) NOT NULL,
    user_id character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    created_on integer NOT NULL,
    offline_flag character varying(4) NOT NULL,
    data text,
    last_session_refresh integer DEFAULT 0 NOT NULL,
    broker_session_id character varying(1024),
    version integer DEFAULT 0
);


ALTER TABLE public.offline_user_session OWNER TO citizix_user;

--
-- Name: org; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.org (
    id character varying(255) NOT NULL,
    enabled boolean NOT NULL,
    realm_id character varying(255) NOT NULL,
    group_id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(4000),
    alias character varying(255) NOT NULL,
    redirect_url character varying(2048)
);


ALTER TABLE public.org OWNER TO citizix_user;

--
-- Name: org_domain; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.org_domain (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    verified boolean NOT NULL,
    org_id character varying(255) NOT NULL
);


ALTER TABLE public.org_domain OWNER TO citizix_user;

--
-- Name: policy_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.policy_config (
    policy_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value text
);


ALTER TABLE public.policy_config OWNER TO citizix_user;

--
-- Name: protocol_mapper; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.protocol_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    protocol character varying(255) NOT NULL,
    protocol_mapper_name character varying(255) NOT NULL,
    client_id character varying(36),
    client_scope_id character varying(36)
);


ALTER TABLE public.protocol_mapper OWNER TO citizix_user;

--
-- Name: protocol_mapper_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.protocol_mapper_config (
    protocol_mapper_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.protocol_mapper_config OWNER TO citizix_user;

--
-- Name: realm; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm (
    id character varying(36) NOT NULL,
    access_code_lifespan integer,
    user_action_lifespan integer,
    access_token_lifespan integer,
    account_theme character varying(255),
    admin_theme character varying(255),
    email_theme character varying(255),
    enabled boolean DEFAULT false NOT NULL,
    events_enabled boolean DEFAULT false NOT NULL,
    events_expiration bigint,
    login_theme character varying(255),
    name character varying(255),
    not_before integer,
    password_policy character varying(2550),
    registration_allowed boolean DEFAULT false NOT NULL,
    remember_me boolean DEFAULT false NOT NULL,
    reset_password_allowed boolean DEFAULT false NOT NULL,
    social boolean DEFAULT false NOT NULL,
    ssl_required character varying(255),
    sso_idle_timeout integer,
    sso_max_lifespan integer,
    update_profile_on_soc_login boolean DEFAULT false NOT NULL,
    verify_email boolean DEFAULT false NOT NULL,
    master_admin_client character varying(36),
    login_lifespan integer,
    internationalization_enabled boolean DEFAULT false NOT NULL,
    default_locale character varying(255),
    reg_email_as_username boolean DEFAULT false NOT NULL,
    admin_events_enabled boolean DEFAULT false NOT NULL,
    admin_events_details_enabled boolean DEFAULT false NOT NULL,
    edit_username_allowed boolean DEFAULT false NOT NULL,
    otp_policy_counter integer DEFAULT 0,
    otp_policy_window integer DEFAULT 1,
    otp_policy_period integer DEFAULT 30,
    otp_policy_digits integer DEFAULT 6,
    otp_policy_alg character varying(36) DEFAULT 'HmacSHA1'::character varying,
    otp_policy_type character varying(36) DEFAULT 'totp'::character varying,
    browser_flow character varying(36),
    registration_flow character varying(36),
    direct_grant_flow character varying(36),
    reset_credentials_flow character varying(36),
    client_auth_flow character varying(36),
    offline_session_idle_timeout integer DEFAULT 0,
    revoke_refresh_token boolean DEFAULT false NOT NULL,
    access_token_life_implicit integer DEFAULT 0,
    login_with_email_allowed boolean DEFAULT true NOT NULL,
    duplicate_emails_allowed boolean DEFAULT false NOT NULL,
    docker_auth_flow character varying(36),
    refresh_token_max_reuse integer DEFAULT 0,
    allow_user_managed_access boolean DEFAULT false NOT NULL,
    sso_max_lifespan_remember_me integer DEFAULT 0 NOT NULL,
    sso_idle_timeout_remember_me integer DEFAULT 0 NOT NULL,
    default_role character varying(255)
);


ALTER TABLE public.realm OWNER TO citizix_user;

--
-- Name: realm_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_attribute (
    name character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL,
    value text
);


ALTER TABLE public.realm_attribute OWNER TO citizix_user;

--
-- Name: realm_default_groups; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_default_groups (
    realm_id character varying(36) NOT NULL,
    group_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_default_groups OWNER TO citizix_user;

--
-- Name: realm_enabled_event_types; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_enabled_event_types (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_enabled_event_types OWNER TO citizix_user;

--
-- Name: realm_events_listeners; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_events_listeners (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_events_listeners OWNER TO citizix_user;

--
-- Name: realm_localizations; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_localizations (
    realm_id character varying(255) NOT NULL,
    locale character varying(255) NOT NULL,
    texts text NOT NULL
);


ALTER TABLE public.realm_localizations OWNER TO citizix_user;

--
-- Name: realm_required_credential; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_required_credential (
    type character varying(255) NOT NULL,
    form_label character varying(255),
    input boolean DEFAULT false NOT NULL,
    secret boolean DEFAULT false NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.realm_required_credential OWNER TO citizix_user;

--
-- Name: realm_smtp_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_smtp_config (
    realm_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.realm_smtp_config OWNER TO citizix_user;

--
-- Name: realm_supported_locales; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.realm_supported_locales (
    realm_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.realm_supported_locales OWNER TO citizix_user;

--
-- Name: redirect_uris; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.redirect_uris (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.redirect_uris OWNER TO citizix_user;

--
-- Name: required_action_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.required_action_config (
    required_action_id character varying(36) NOT NULL,
    value text,
    name character varying(255) NOT NULL
);


ALTER TABLE public.required_action_config OWNER TO citizix_user;

--
-- Name: required_action_provider; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.required_action_provider (
    id character varying(36) NOT NULL,
    alias character varying(255),
    name character varying(255),
    realm_id character varying(36),
    enabled boolean DEFAULT false NOT NULL,
    default_action boolean DEFAULT false NOT NULL,
    provider_id character varying(255),
    priority integer
);


ALTER TABLE public.required_action_provider OWNER TO citizix_user;

--
-- Name: resource_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_attribute (
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255),
    resource_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_attribute OWNER TO citizix_user;

--
-- Name: resource_policy; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_policy (
    resource_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_policy OWNER TO citizix_user;

--
-- Name: resource_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_scope (
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.resource_scope OWNER TO citizix_user;

--
-- Name: resource_server; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_server (
    id character varying(36) NOT NULL,
    allow_rs_remote_mgmt boolean DEFAULT false NOT NULL,
    policy_enforce_mode smallint NOT NULL,
    decision_strategy smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.resource_server OWNER TO citizix_user;

--
-- Name: resource_server_perm_ticket; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_server_perm_ticket (
    id character varying(36) NOT NULL,
    owner character varying(255) NOT NULL,
    requester character varying(255) NOT NULL,
    created_timestamp bigint NOT NULL,
    granted_timestamp bigint,
    resource_id character varying(36) NOT NULL,
    scope_id character varying(36),
    resource_server_id character varying(36) NOT NULL,
    policy_id character varying(36)
);


ALTER TABLE public.resource_server_perm_ticket OWNER TO citizix_user;

--
-- Name: resource_server_policy; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_server_policy (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    type character varying(255) NOT NULL,
    decision_strategy smallint,
    logic smallint,
    resource_server_id character varying(36) NOT NULL,
    owner character varying(255)
);


ALTER TABLE public.resource_server_policy OWNER TO citizix_user;

--
-- Name: resource_server_resource; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_server_resource (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(255),
    icon_uri character varying(255),
    owner character varying(255) NOT NULL,
    resource_server_id character varying(36) NOT NULL,
    owner_managed_access boolean DEFAULT false NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_resource OWNER TO citizix_user;

--
-- Name: resource_server_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_server_scope (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    icon_uri character varying(255),
    resource_server_id character varying(36) NOT NULL,
    display_name character varying(255)
);


ALTER TABLE public.resource_server_scope OWNER TO citizix_user;

--
-- Name: resource_uris; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.resource_uris (
    resource_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.resource_uris OWNER TO citizix_user;

--
-- Name: revoked_token; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.revoked_token (
    id character varying(255) NOT NULL,
    expire bigint NOT NULL
);


ALTER TABLE public.revoked_token OWNER TO citizix_user;

--
-- Name: role_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.role_attribute (
    id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    value character varying(255)
);


ALTER TABLE public.role_attribute OWNER TO citizix_user;

--
-- Name: scope_mapping; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.scope_mapping (
    client_id character varying(36) NOT NULL,
    role_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_mapping OWNER TO citizix_user;

--
-- Name: scope_policy; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.scope_policy (
    scope_id character varying(36) NOT NULL,
    policy_id character varying(36) NOT NULL
);


ALTER TABLE public.scope_policy OWNER TO citizix_user;

--
-- Name: user_attribute; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_attribute (
    name character varying(255) NOT NULL,
    value character varying(255),
    user_id character varying(36) NOT NULL,
    id character varying(36) DEFAULT 'sybase-needs-something-here'::character varying NOT NULL,
    long_value_hash bytea,
    long_value_hash_lower_case bytea,
    long_value text
);


ALTER TABLE public.user_attribute OWNER TO citizix_user;

--
-- Name: user_consent; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_consent (
    id character varying(36) NOT NULL,
    client_id character varying(255),
    user_id character varying(36) NOT NULL,
    created_date bigint,
    last_updated_date bigint,
    client_storage_provider character varying(36),
    external_client_id character varying(255)
);


ALTER TABLE public.user_consent OWNER TO citizix_user;

--
-- Name: user_consent_client_scope; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_consent_client_scope (
    user_consent_id character varying(36) NOT NULL,
    scope_id character varying(36) NOT NULL
);


ALTER TABLE public.user_consent_client_scope OWNER TO citizix_user;

--
-- Name: user_entity; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_entity (
    id character varying(36) NOT NULL,
    email character varying(255),
    email_constraint character varying(255),
    email_verified boolean DEFAULT false NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    federation_link character varying(255),
    first_name character varying(255),
    last_name character varying(255),
    realm_id character varying(255),
    username character varying(255),
    created_timestamp bigint,
    service_account_client_link character varying(255),
    not_before integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.user_entity OWNER TO citizix_user;

--
-- Name: user_federation_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_federation_config (
    user_federation_provider_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_config OWNER TO citizix_user;

--
-- Name: user_federation_mapper; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_federation_mapper (
    id character varying(36) NOT NULL,
    name character varying(255) NOT NULL,
    federation_provider_id character varying(36) NOT NULL,
    federation_mapper_type character varying(255) NOT NULL,
    realm_id character varying(36) NOT NULL
);


ALTER TABLE public.user_federation_mapper OWNER TO citizix_user;

--
-- Name: user_federation_mapper_config; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_federation_mapper_config (
    user_federation_mapper_id character varying(36) NOT NULL,
    value character varying(255),
    name character varying(255) NOT NULL
);


ALTER TABLE public.user_federation_mapper_config OWNER TO citizix_user;

--
-- Name: user_federation_provider; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_federation_provider (
    id character varying(36) NOT NULL,
    changed_sync_period integer,
    display_name character varying(255),
    full_sync_period integer,
    last_sync integer,
    priority integer,
    provider_name character varying(255),
    realm_id character varying(36)
);


ALTER TABLE public.user_federation_provider OWNER TO citizix_user;

--
-- Name: user_group_membership; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_group_membership (
    group_id character varying(36) NOT NULL,
    user_id character varying(36) NOT NULL,
    membership_type character varying(255) NOT NULL
);


ALTER TABLE public.user_group_membership OWNER TO citizix_user;

--
-- Name: user_required_action; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_required_action (
    user_id character varying(36) NOT NULL,
    required_action character varying(255) DEFAULT ' '::character varying NOT NULL
);


ALTER TABLE public.user_required_action OWNER TO citizix_user;

--
-- Name: user_role_mapping; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.user_role_mapping (
    role_id character varying(255) NOT NULL,
    user_id character varying(36) NOT NULL
);


ALTER TABLE public.user_role_mapping OWNER TO citizix_user;

--
-- Name: username_login_failure; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.username_login_failure (
    realm_id character varying(36) NOT NULL,
    username character varying(255) NOT NULL,
    failed_login_not_before integer,
    last_failure bigint,
    last_ip_failure character varying(255),
    num_failures integer
);


ALTER TABLE public.username_login_failure OWNER TO citizix_user;

--
-- Name: web_origins; Type: TABLE; Schema: public; Owner: citizix_user
--

CREATE TABLE public.web_origins (
    client_id character varying(36) NOT NULL,
    value character varying(255) NOT NULL
);


ALTER TABLE public.web_origins OWNER TO citizix_user;

--
-- Name: flyway_schema_history; Type: TABLE; Schema: user_db; Owner: citizix_user
--

CREATE TABLE user_db.flyway_schema_history (
    installed_rank integer NOT NULL,
    version character varying(50),
    description character varying(200) NOT NULL,
    type character varying(20) NOT NULL,
    script character varying(1000) NOT NULL,
    checksum integer,
    installed_by character varying(100) NOT NULL,
    installed_on timestamp without time zone DEFAULT now() NOT NULL,
    execution_time integer NOT NULL,
    success boolean NOT NULL
);


ALTER TABLE user_db.flyway_schema_history OWNER TO citizix_user;

--
-- Name: user_record; Type: TABLE; Schema: user_db; Owner: citizix_user
--

CREATE TABLE user_db.user_record (
    user_id character varying(200) NOT NULL,
    name character varying(200) NOT NULL,
    age integer NOT NULL,
    gender character varying(20),
    created_time timestamp without time zone NOT NULL,
    updated_time timestamp without time zone NOT NULL,
    CONSTRAINT user_record_gender_check CHECK (((gender)::bpchar = ANY (ARRAY['M'::bpchar, 'F'::bpchar])))
);


ALTER TABLE user_db.user_record OWNER TO citizix_user;

--
-- Data for Name: flyway_schema_history; Type: TABLE DATA; Schema: invoice_db; Owner: citizix_user
--

COPY invoice_db.flyway_schema_history (installed_rank, version, description, type, script, checksum, installed_by, installed_on, execution_time, success) FROM stdin;
0	\N	<< Flyway Schema Creation >>	SCHEMA	"invoice_db"	\N	citizix_user	2026-11-21 20:59:15.10689	0	t
1	20261121.100	CREATE INVOICE	SQL	V20261121_100__CREATE_INVOICE.sql	1654934550	citizix_user	2026-11-21 21:00:36.084933	45	t
2	20261121.101	INSERT DUMMY DATA	SQL	V20261121_101__INSERT_DUMMY_DATA.sql	-1387931799	citizix_user	2026-11-21 21:33:47.074436	49	t
\.


--
-- Data for Name: invoice; Type: TABLE DATA; Schema: invoice_db; Owner: citizix_user
--

COPY invoice_db.invoice (invoice_id, user_id, invoice_number, product_ids, create_time, updated_time) FROM stdin;
c2be6a72-41c6-4a53-b406-f164d77c3321	8a97e452-9511-4de2-b805-1ea5d82cc646	897765	1,2	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
c2be8a72-41c6-4a53-b406-f164d77c3321	8a97e452-9511-4de2-b805-1ea5d82cc646	44	8,9,10	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
c2be2a72-41c6-4a53-b406-f164d77c3321	8a97e452-9511-4de2-b805-1ea5d82cc646	22	1,2,3,4,5	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
0a5c33e3-7164-493e-bc77-ad6d40e0b9a3	8a97e459-9511-4de2-b805-1ea5d82cc646	5454	1,2,8,9	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
0a5c33e3-7164-493e-bc77-ad6d40e0b9a5	8a97e459-9511-4de2-b805-1ea5d82cc646	133	6,18,16	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
0a5c33e3-7164-493e-bc77-ad6d40e0b9a1	8a97e459-9511-4de2-b805-1ea5d82cc646	333	11,22	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
3e782ae1-4e50-41cc-93b0-704ead49c1fb	8a97e452-9511-4de2-b805-1ea5d82cc646	45454	21,12	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
3e782ae2-4e50-41cc-93b0-704ead49c1fb	8a97e452-9511-4de2-b805-1ea5d82cc646	33	14,27	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
3e782ae3-4e50-41cc-93b0-704ead49c1fb	8a97e452-9511-4de2-b805-1ea5d82cc646	2211	1,28	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
c57b80bb-1809-44dc-911f-e0480d39fd5d	8a97e455-9511-4de2-b805-1ea5d82cc646	87	12,26	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
c57b80bb-1809-44dc-911f-e0480d39fd1d	8a97e455-9511-4de2-b805-1ea5d82cc646	7676	12,21	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
c57b80bb-1809-44dc-911f-e0480d39fd12d	8a97e455-9511-4de2-b805-1ea5d82cc646	545	13,24	2026-11-21 21:33:47.164032	2026-11-21 21:33:47.164032
\.


--
-- Data for Name: admin_event_entity; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.admin_event_entity (id, admin_event_time, realm_id, operation_type, auth_realm_id, auth_client_id, auth_user_id, ip_address, resource_path, representation, error, resource_type, details_json) FROM stdin;
\.


--
-- Data for Name: associated_policy; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.associated_policy (policy_id, associated_policy_id) FROM stdin;
\.


--
-- Data for Name: authentication_execution; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.authentication_execution (id, alias, authenticator, realm_id, flow_id, requirement, priority, authenticator_flow, auth_flow_id, auth_config) FROM stdin;
44fd10bc-23a0-4f93-a59c-03549cd97f6e	\N	auth-cookie	e3151691-3228-4aa4-9232-14a3aea0fa15	ba433f28-cc50-4606-9c4c-9e8a5b2524ca	2	10	f	\N	\N
af332de9-e174-4a45-a4f5-639848bbc69b	\N	auth-spnego	e3151691-3228-4aa4-9232-14a3aea0fa15	ba433f28-cc50-4606-9c4c-9e8a5b2524ca	3	20	f	\N	\N
88ee7cca-8399-45df-8811-cb5ebcda8c98	\N	identity-provider-redirector	e3151691-3228-4aa4-9232-14a3aea0fa15	ba433f28-cc50-4606-9c4c-9e8a5b2524ca	2	25	f	\N	\N
29963be4-35d4-4137-8434-ad49e2f36fb6	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	ba433f28-cc50-4606-9c4c-9e8a5b2524ca	2	30	t	0a4e421d-025d-4ce3-b3af-e7c5a80c18d6	\N
0e8566ae-789a-45f1-ace8-6ed42de13a20	\N	auth-username-password-form	e3151691-3228-4aa4-9232-14a3aea0fa15	0a4e421d-025d-4ce3-b3af-e7c5a80c18d6	0	10	f	\N	\N
05c4a318-ad51-4040-8046-f1a157dfd04d	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	0a4e421d-025d-4ce3-b3af-e7c5a80c18d6	1	20	t	8ef9f416-933b-4ba5-90fc-b9e16468fbd0	\N
b1455549-e944-466b-a253-b72d2c0d35a8	\N	conditional-user-configured	e3151691-3228-4aa4-9232-14a3aea0fa15	8ef9f416-933b-4ba5-90fc-b9e16468fbd0	0	10	f	\N	\N
856c9a43-2933-4439-9fbb-b3c70838b8f6	\N	auth-otp-form	e3151691-3228-4aa4-9232-14a3aea0fa15	8ef9f416-933b-4ba5-90fc-b9e16468fbd0	0	20	f	\N	\N
5ea13b49-3b11-4174-9205-bb6b064a7405	\N	direct-grant-validate-username	e3151691-3228-4aa4-9232-14a3aea0fa15	1487ea24-9f93-4577-9c40-bb296de70e72	0	10	f	\N	\N
410ba8ce-b0d0-4d16-934c-08b365cecaa7	\N	direct-grant-validate-password	e3151691-3228-4aa4-9232-14a3aea0fa15	1487ea24-9f93-4577-9c40-bb296de70e72	0	20	f	\N	\N
0e5475a1-a93b-43d4-af69-3a171a8d99c6	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	1487ea24-9f93-4577-9c40-bb296de70e72	1	30	t	5382bfc4-4016-40e0-b6ec-d35a84d19e6f	\N
05b9dbff-9237-4657-97c6-d83cd4ada757	\N	conditional-user-configured	e3151691-3228-4aa4-9232-14a3aea0fa15	5382bfc4-4016-40e0-b6ec-d35a84d19e6f	0	10	f	\N	\N
c28f7172-12c9-4183-8a2e-d84fd677c1e0	\N	direct-grant-validate-otp	e3151691-3228-4aa4-9232-14a3aea0fa15	5382bfc4-4016-40e0-b6ec-d35a84d19e6f	0	20	f	\N	\N
480d9b50-e11a-4c9e-b091-d21cefa5ec9d	\N	registration-page-form	e3151691-3228-4aa4-9232-14a3aea0fa15	c4bb1792-27b7-4c4f-8cc0-2e5a95ff5c50	0	10	t	05262760-ee27-40fb-9ba5-1854d9dcd446	\N
4d78c0d1-7589-42fd-8d61-f83370418c3c	\N	registration-user-creation	e3151691-3228-4aa4-9232-14a3aea0fa15	05262760-ee27-40fb-9ba5-1854d9dcd446	0	20	f	\N	\N
f6783858-348a-428c-aa6b-cc5a492bd76b	\N	registration-password-action	e3151691-3228-4aa4-9232-14a3aea0fa15	05262760-ee27-40fb-9ba5-1854d9dcd446	0	50	f	\N	\N
b5fa8719-c9eb-46f2-962c-245c923e741d	\N	registration-recaptcha-action	e3151691-3228-4aa4-9232-14a3aea0fa15	05262760-ee27-40fb-9ba5-1854d9dcd446	3	60	f	\N	\N
06bb2cdb-416d-4689-a8aa-f0c558f821b7	\N	registration-terms-and-conditions	e3151691-3228-4aa4-9232-14a3aea0fa15	05262760-ee27-40fb-9ba5-1854d9dcd446	3	70	f	\N	\N
a039bfae-d27f-4b79-b9a9-a0957b3dce85	\N	reset-credentials-choose-user	e3151691-3228-4aa4-9232-14a3aea0fa15	1f518cbb-4470-45c9-b588-066f435819a2	0	10	f	\N	\N
6056baaa-6416-430a-ba62-7e6836684181	\N	reset-credential-email	e3151691-3228-4aa4-9232-14a3aea0fa15	1f518cbb-4470-45c9-b588-066f435819a2	0	20	f	\N	\N
0d4fe784-2b84-4fb6-8018-1ce2dab4deab	\N	reset-password	e3151691-3228-4aa4-9232-14a3aea0fa15	1f518cbb-4470-45c9-b588-066f435819a2	0	30	f	\N	\N
8dc66083-b7a5-4b82-9db3-b6af4fa4a01c	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	1f518cbb-4470-45c9-b588-066f435819a2	1	40	t	8f5a0843-4ed7-4221-ad89-23e0ab843cf0	\N
1c3615a6-6447-47e2-8ebf-6c9aa4187b3a	\N	conditional-user-configured	e3151691-3228-4aa4-9232-14a3aea0fa15	8f5a0843-4ed7-4221-ad89-23e0ab843cf0	0	10	f	\N	\N
c41d4821-258c-4e97-83bc-d9409e0c583b	\N	reset-otp	e3151691-3228-4aa4-9232-14a3aea0fa15	8f5a0843-4ed7-4221-ad89-23e0ab843cf0	0	20	f	\N	\N
3f99de33-4024-4dcc-9599-ef219440a1c3	\N	client-secret	e3151691-3228-4aa4-9232-14a3aea0fa15	163bad5b-356b-4514-8a35-2520dbf53c78	2	10	f	\N	\N
3c46cf70-3b13-4b03-a703-9b6b8c0d6f9e	\N	client-jwt	e3151691-3228-4aa4-9232-14a3aea0fa15	163bad5b-356b-4514-8a35-2520dbf53c78	2	20	f	\N	\N
373e4a27-ac49-4e06-bd04-bf9c3f49053b	\N	client-secret-jwt	e3151691-3228-4aa4-9232-14a3aea0fa15	163bad5b-356b-4514-8a35-2520dbf53c78	2	30	f	\N	\N
db3ca42f-3ef6-4a89-80f4-7d9105f60be7	\N	client-x509	e3151691-3228-4aa4-9232-14a3aea0fa15	163bad5b-356b-4514-8a35-2520dbf53c78	2	40	f	\N	\N
8c406450-bc43-4f6a-9245-659095e4d605	\N	idp-review-profile	e3151691-3228-4aa4-9232-14a3aea0fa15	9980d6fc-5e50-40a6-9869-8a06c4d010a8	0	10	f	\N	d2a7cf7e-b9dd-4f00-8b83-68d3797a5458
fbec51c0-7732-4eac-936c-0049bebc94b5	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	9980d6fc-5e50-40a6-9869-8a06c4d010a8	0	20	t	dd6fd9ab-715d-4a1b-8343-4cd9a0458d7f	\N
9062b173-02ee-407c-a0bf-120bc356f2c3	\N	idp-create-user-if-unique	e3151691-3228-4aa4-9232-14a3aea0fa15	dd6fd9ab-715d-4a1b-8343-4cd9a0458d7f	2	10	f	\N	07352e3f-708f-45d5-a04c-e8fa5cc4a2c5
18646e9e-0c69-4f9b-882f-eddb8d7c0996	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	dd6fd9ab-715d-4a1b-8343-4cd9a0458d7f	2	20	t	28580e73-de00-4fa8-badc-f2cc97cfb946	\N
e121714d-8578-4482-94c2-9ecfc677c4fc	\N	idp-confirm-link	e3151691-3228-4aa4-9232-14a3aea0fa15	28580e73-de00-4fa8-badc-f2cc97cfb946	0	10	f	\N	\N
68b35c58-0712-4928-b98d-519e0884c734	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	28580e73-de00-4fa8-badc-f2cc97cfb946	0	20	t	5341542d-72ee-4f76-8334-e67bea30cca4	\N
20009e92-9352-4a60-a909-fda94c9e6b13	\N	idp-email-verification	e3151691-3228-4aa4-9232-14a3aea0fa15	5341542d-72ee-4f76-8334-e67bea30cca4	2	10	f	\N	\N
389c2328-5488-4f06-a81e-893f0842081a	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	5341542d-72ee-4f76-8334-e67bea30cca4	2	20	t	da77306b-94a0-4922-a5d5-a0c3dbaa0069	\N
1e90551f-c97a-460f-afa7-42b8a188db0d	\N	idp-username-password-form	e3151691-3228-4aa4-9232-14a3aea0fa15	da77306b-94a0-4922-a5d5-a0c3dbaa0069	0	10	f	\N	\N
a68932c0-813b-4b35-a871-681d3911f773	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	da77306b-94a0-4922-a5d5-a0c3dbaa0069	1	20	t	cef025e7-0c56-448c-bc19-11ef9db07871	\N
3750e577-80c6-4e38-b054-bc3dc8001388	\N	conditional-user-configured	e3151691-3228-4aa4-9232-14a3aea0fa15	cef025e7-0c56-448c-bc19-11ef9db07871	0	10	f	\N	\N
6cf53e3b-c4c0-49f7-8747-3374c481f1fa	\N	auth-otp-form	e3151691-3228-4aa4-9232-14a3aea0fa15	cef025e7-0c56-448c-bc19-11ef9db07871	0	20	f	\N	\N
235fd5bc-576f-4fc9-8c90-7ad8fc60739f	\N	http-basic-authenticator	e3151691-3228-4aa4-9232-14a3aea0fa15	b77d70d9-2de3-4573-8e8e-bf27434a1b3e	0	10	f	\N	\N
ef4891cf-2b92-4c6a-8a35-f257fc8aa9bf	\N	docker-http-basic-authenticator	e3151691-3228-4aa4-9232-14a3aea0fa15	343c7bd5-d262-48d8-8342-656c270af590	0	10	f	\N	\N
9920d35a-6cfb-4d91-9af3-1ba2ad9dc8c9	\N	auth-cookie	2044e284-f44b-4504-a5fc-0c57fb95ecf1	462840fe-e343-4ae2-b8ca-d9acd002901a	2	10	f	\N	\N
ada4d410-02c9-4924-8870-944c0a0e426a	\N	auth-spnego	2044e284-f44b-4504-a5fc-0c57fb95ecf1	462840fe-e343-4ae2-b8ca-d9acd002901a	3	20	f	\N	\N
c2083c30-efe7-4020-b321-34cc11d9d1af	\N	identity-provider-redirector	2044e284-f44b-4504-a5fc-0c57fb95ecf1	462840fe-e343-4ae2-b8ca-d9acd002901a	2	25	f	\N	\N
566c984c-0310-4db9-8fa5-addc48429a46	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	462840fe-e343-4ae2-b8ca-d9acd002901a	2	30	t	0dcfa3c5-fb52-4285-9dac-186875b10fd5	\N
362fe66d-0a54-4a67-bb60-0f5944f637dd	\N	auth-username-password-form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0dcfa3c5-fb52-4285-9dac-186875b10fd5	0	10	f	\N	\N
f37055dc-316a-4002-a394-27317d9ea2bf	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0dcfa3c5-fb52-4285-9dac-186875b10fd5	1	20	t	09aefefa-12d3-4610-8837-be53c7187b0c	\N
53dd10c7-ee48-406e-9909-55fd08ccb878	\N	conditional-user-configured	2044e284-f44b-4504-a5fc-0c57fb95ecf1	09aefefa-12d3-4610-8837-be53c7187b0c	0	10	f	\N	\N
f1276b6d-4c49-469c-8c7a-d2921d7d3689	\N	auth-otp-form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	09aefefa-12d3-4610-8837-be53c7187b0c	0	20	f	\N	\N
161f0991-5e3e-411d-9184-db50150df831	\N	direct-grant-validate-username	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f5a446bc-b624-4eb8-bfcd-dfaded2df49f	0	10	f	\N	\N
68492b19-985d-4561-91d2-76300aebd363	\N	direct-grant-validate-password	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f5a446bc-b624-4eb8-bfcd-dfaded2df49f	0	20	f	\N	\N
dc0ff655-7c03-4b7c-b25f-4c95338191d1	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f5a446bc-b624-4eb8-bfcd-dfaded2df49f	1	30	t	e6f66b89-f601-4c2c-917c-e2c1612b85c4	\N
1878c134-62c2-4fc5-aab0-dbd2ffb42522	\N	conditional-user-configured	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e6f66b89-f601-4c2c-917c-e2c1612b85c4	0	10	f	\N	\N
301eae61-221c-49f1-bac1-59474bcfc81f	\N	direct-grant-validate-otp	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e6f66b89-f601-4c2c-917c-e2c1612b85c4	0	20	f	\N	\N
8f520acc-9c77-4b67-9f2f-ce28d3f3f620	\N	registration-page-form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	2c83305a-3849-4904-ad13-33d42c565937	0	10	t	dab27322-5299-4bcc-99e9-c878cff25c82	\N
6cd09ede-e054-43ad-bace-870f78cfa2ed	\N	registration-user-creation	2044e284-f44b-4504-a5fc-0c57fb95ecf1	dab27322-5299-4bcc-99e9-c878cff25c82	0	20	f	\N	\N
93aff68e-24f5-4943-92ec-2adc89f34855	\N	registration-password-action	2044e284-f44b-4504-a5fc-0c57fb95ecf1	dab27322-5299-4bcc-99e9-c878cff25c82	0	50	f	\N	\N
519a6479-b630-4a98-a3e1-607ef6f23f60	\N	registration-recaptcha-action	2044e284-f44b-4504-a5fc-0c57fb95ecf1	dab27322-5299-4bcc-99e9-c878cff25c82	3	60	f	\N	\N
c72acaa4-5fd8-461b-a5d6-8b0395f27a90	\N	reset-credentials-choose-user	2044e284-f44b-4504-a5fc-0c57fb95ecf1	c02a086e-9d96-41a6-9f8d-67281bec427a	0	10	f	\N	\N
cc10736a-ff91-4efc-9007-1de66fd88ddf	\N	reset-credential-email	2044e284-f44b-4504-a5fc-0c57fb95ecf1	c02a086e-9d96-41a6-9f8d-67281bec427a	0	20	f	\N	\N
36a939df-da64-4daf-9da1-b17fc05ab241	\N	reset-password	2044e284-f44b-4504-a5fc-0c57fb95ecf1	c02a086e-9d96-41a6-9f8d-67281bec427a	0	30	f	\N	\N
c370b633-727a-4ef2-a934-01ccc4c5dcbe	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	c02a086e-9d96-41a6-9f8d-67281bec427a	1	40	t	343bc207-3927-4514-968b-f7ffc36ba673	\N
9022da93-acbd-41a7-9b98-d603f5d37c26	\N	conditional-user-configured	2044e284-f44b-4504-a5fc-0c57fb95ecf1	343bc207-3927-4514-968b-f7ffc36ba673	0	10	f	\N	\N
9548e179-6c9b-4403-afae-c5af1f803467	\N	reset-otp	2044e284-f44b-4504-a5fc-0c57fb95ecf1	343bc207-3927-4514-968b-f7ffc36ba673	0	20	f	\N	\N
6bdde7ba-7eee-4d4e-b8f1-f1872c6f2b9e	\N	client-secret	2044e284-f44b-4504-a5fc-0c57fb95ecf1	220828d6-c10a-424f-bb01-63389b1a8e51	2	10	f	\N	\N
05b7e3d4-a64b-4305-a823-154771989084	\N	client-jwt	2044e284-f44b-4504-a5fc-0c57fb95ecf1	220828d6-c10a-424f-bb01-63389b1a8e51	2	20	f	\N	\N
764c576a-fc9b-4c52-a3ad-19b08ffa1c7d	\N	client-secret-jwt	2044e284-f44b-4504-a5fc-0c57fb95ecf1	220828d6-c10a-424f-bb01-63389b1a8e51	2	30	f	\N	\N
6ee1760c-7604-4fe2-84b3-adf1795fc589	\N	client-x509	2044e284-f44b-4504-a5fc-0c57fb95ecf1	220828d6-c10a-424f-bb01-63389b1a8e51	2	40	f	\N	\N
bb995b0f-c956-485a-a3ab-bece6504bbdd	\N	idp-review-profile	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e214eae0-91c6-4e7d-b5de-309fca0f2195	0	10	f	\N	6a89c827-e181-4fca-b599-304d4c695ae3
e29a2120-d81f-41a9-8f24-b5ed075a3bf0	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e214eae0-91c6-4e7d-b5de-309fca0f2195	0	20	t	008ef4f8-a09f-4117-a326-c8135cf4b37a	\N
6674f33b-b328-4f38-9ca5-a02611d81164	\N	idp-create-user-if-unique	2044e284-f44b-4504-a5fc-0c57fb95ecf1	008ef4f8-a09f-4117-a326-c8135cf4b37a	2	10	f	\N	ab944137-42ac-4fea-a227-4bbebd28db0a
2f5a0410-9f9d-4c58-b3ed-c0384e0aca88	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	008ef4f8-a09f-4117-a326-c8135cf4b37a	2	20	t	fc49f45d-d928-4bc5-8915-d667e8d3850d	\N
efe65ea2-1d48-439a-abe9-3438227d8132	\N	idp-confirm-link	2044e284-f44b-4504-a5fc-0c57fb95ecf1	fc49f45d-d928-4bc5-8915-d667e8d3850d	0	10	f	\N	\N
e5768b6b-ae16-4795-801f-5c4e915d263b	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	fc49f45d-d928-4bc5-8915-d667e8d3850d	0	20	t	f8d4ae33-59cd-4d33-997a-8bd68920bced	\N
4b3c9610-0151-4d40-b9cd-e52b1b64e96e	\N	idp-email-verification	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f8d4ae33-59cd-4d33-997a-8bd68920bced	2	10	f	\N	\N
d8d5ad1f-39c8-4235-91a4-404f68e09006	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f8d4ae33-59cd-4d33-997a-8bd68920bced	2	20	t	9e06909c-a32b-40f6-a53b-11b3f6e5568c	\N
d9eb5689-67f9-40c2-95de-cb0a039ece59	\N	idp-username-password-form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	9e06909c-a32b-40f6-a53b-11b3f6e5568c	0	10	f	\N	\N
c6ed8ed0-de1a-494f-9d45-d271169073f1	\N	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	9e06909c-a32b-40f6-a53b-11b3f6e5568c	1	20	t	0b24bf69-2794-4058-aced-4c6435f4b3f1	\N
88cbca6a-e1db-44be-a023-b8af51f134a4	\N	conditional-user-configured	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0b24bf69-2794-4058-aced-4c6435f4b3f1	0	10	f	\N	\N
007d2850-71f2-443e-9ff6-6f8cd56b347f	\N	auth-otp-form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0b24bf69-2794-4058-aced-4c6435f4b3f1	0	20	f	\N	\N
bcd94258-f1a8-4c57-8e07-baa833db625a	\N	http-basic-authenticator	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f35995dc-0648-4cef-be99-add94f2b1e7b	0	10	f	\N	\N
edf6ec6b-ec7d-4e8a-964a-3b9407a8b309	\N	docker-http-basic-authenticator	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e602c710-ec8c-4ccb-9378-ad4f7d98446d	0	10	f	\N	\N
\.


--
-- Data for Name: authentication_flow; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.authentication_flow (id, alias, description, realm_id, provider_id, top_level, built_in) FROM stdin;
ba433f28-cc50-4606-9c4c-9e8a5b2524ca	browser	browser based authentication	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
0a4e421d-025d-4ce3-b3af-e7c5a80c18d6	forms	Username, password, otp and other auth forms.	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
8ef9f416-933b-4ba5-90fc-b9e16468fbd0	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
1487ea24-9f93-4577-9c40-bb296de70e72	direct grant	OpenID Connect Resource Owner Grant	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
5382bfc4-4016-40e0-b6ec-d35a84d19e6f	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
c4bb1792-27b7-4c4f-8cc0-2e5a95ff5c50	registration	registration flow	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
05262760-ee27-40fb-9ba5-1854d9dcd446	registration form	registration form	e3151691-3228-4aa4-9232-14a3aea0fa15	form-flow	f	t
1f518cbb-4470-45c9-b588-066f435819a2	reset credentials	Reset credentials for a user if they forgot their password or something	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
8f5a0843-4ed7-4221-ad89-23e0ab843cf0	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
163bad5b-356b-4514-8a35-2520dbf53c78	clients	Base authentication for clients	e3151691-3228-4aa4-9232-14a3aea0fa15	client-flow	t	t
9980d6fc-5e50-40a6-9869-8a06c4d010a8	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
dd6fd9ab-715d-4a1b-8343-4cd9a0458d7f	User creation or linking	Flow for the existing/non-existing user alternatives	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
28580e73-de00-4fa8-badc-f2cc97cfb946	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
5341542d-72ee-4f76-8334-e67bea30cca4	Account verification options	Method with which to verity the existing account	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
da77306b-94a0-4922-a5d5-a0c3dbaa0069	Verify Existing Account by Re-authentication	Reauthentication of existing account	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
cef025e7-0c56-448c-bc19-11ef9db07871	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	f	t
b77d70d9-2de3-4573-8e8e-bf27434a1b3e	saml ecp	SAML ECP Profile Authentication Flow	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
343c7bd5-d262-48d8-8342-656c270af590	docker auth	Used by Docker clients to authenticate against the IDP	e3151691-3228-4aa4-9232-14a3aea0fa15	basic-flow	t	t
462840fe-e343-4ae2-b8ca-d9acd002901a	browser	browser based authentication	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
0dcfa3c5-fb52-4285-9dac-186875b10fd5	forms	Username, password, otp and other auth forms.	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
09aefefa-12d3-4610-8837-be53c7187b0c	Browser - Conditional OTP	Flow to determine if the OTP is required for the authentication	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
f5a446bc-b624-4eb8-bfcd-dfaded2df49f	direct grant	OpenID Connect Resource Owner Grant	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
e6f66b89-f601-4c2c-917c-e2c1612b85c4	Direct Grant - Conditional OTP	Flow to determine if the OTP is required for the authentication	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
2c83305a-3849-4904-ad13-33d42c565937	registration	registration flow	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
dab27322-5299-4bcc-99e9-c878cff25c82	registration form	registration form	2044e284-f44b-4504-a5fc-0c57fb95ecf1	form-flow	f	t
c02a086e-9d96-41a6-9f8d-67281bec427a	reset credentials	Reset credentials for a user if they forgot their password or something	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
343bc207-3927-4514-968b-f7ffc36ba673	Reset - Conditional OTP	Flow to determine if the OTP should be reset or not. Set to REQUIRED to force.	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
220828d6-c10a-424f-bb01-63389b1a8e51	clients	Base authentication for clients	2044e284-f44b-4504-a5fc-0c57fb95ecf1	client-flow	t	t
e214eae0-91c6-4e7d-b5de-309fca0f2195	first broker login	Actions taken after first broker login with identity provider account, which is not yet linked to any Keycloak account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
008ef4f8-a09f-4117-a326-c8135cf4b37a	User creation or linking	Flow for the existing/non-existing user alternatives	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
fc49f45d-d928-4bc5-8915-d667e8d3850d	Handle Existing Account	Handle what to do if there is existing account with same email/username like authenticated identity provider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
f8d4ae33-59cd-4d33-997a-8bd68920bced	Account verification options	Method with which to verity the existing account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
9e06909c-a32b-40f6-a53b-11b3f6e5568c	Verify Existing Account by Re-authentication	Reauthentication of existing account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
0b24bf69-2794-4058-aced-4c6435f4b3f1	First broker login - Conditional OTP	Flow to determine if the OTP is required for the authentication	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	f	t
f35995dc-0648-4cef-be99-add94f2b1e7b	saml ecp	SAML ECP Profile Authentication Flow	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
e602c710-ec8c-4ccb-9378-ad4f7d98446d	docker auth	Used by Docker clients to authenticate against the IDP	2044e284-f44b-4504-a5fc-0c57fb95ecf1	basic-flow	t	t
\.


--
-- Data for Name: authenticator_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.authenticator_config (id, alias, realm_id) FROM stdin;
d2a7cf7e-b9dd-4f00-8b83-68d3797a5458	review profile config	e3151691-3228-4aa4-9232-14a3aea0fa15
07352e3f-708f-45d5-a04c-e8fa5cc4a2c5	create unique user config	e3151691-3228-4aa4-9232-14a3aea0fa15
6a89c827-e181-4fca-b599-304d4c695ae3	review profile config	2044e284-f44b-4504-a5fc-0c57fb95ecf1
ab944137-42ac-4fea-a227-4bbebd28db0a	create unique user config	2044e284-f44b-4504-a5fc-0c57fb95ecf1
\.


--
-- Data for Name: authenticator_config_entry; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.authenticator_config_entry (authenticator_id, value, name) FROM stdin;
07352e3f-708f-45d5-a04c-e8fa5cc4a2c5	false	require.password.update.after.registration
d2a7cf7e-b9dd-4f00-8b83-68d3797a5458	missing	update.profile.on.first.login
6a89c827-e181-4fca-b599-304d4c695ae3	missing	update.profile.on.first.login
ab944137-42ac-4fea-a227-4bbebd28db0a	false	require.password.update.after.registration
\.


--
-- Data for Name: broker_link; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.broker_link (identity_provider, storage_provider_id, realm_id, broker_user_id, broker_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client (id, enabled, full_scope_allowed, client_id, not_before, public_client, secret, base_url, bearer_only, management_url, surrogate_auth_required, realm_id, protocol, node_rereg_timeout, frontchannel_logout, consent_required, name, service_accounts_enabled, client_authenticator_type, root_url, description, registration_token, standard_flow_enabled, implicit_flow_enabled, direct_access_grants_enabled, always_display_in_console) FROM stdin;
edb8f59e-09f7-478e-b587-5da906e30d62	t	f	master-realm	0	f	\N	\N	t	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	0	f	f	master Realm	f	client-secret	\N	\N	\N	t	f	f	f
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	f	account	0	t	\N	/realms/master/account/	f	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
e6e21d37-0f12-436a-9270-a9e852e60eb0	t	f	account-console	0	t	\N	/realms/master/account/	f	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
279e094a-e787-4139-b397-1ed01d1fd55d	t	f	broker	0	f	\N	\N	t	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	f	retail-realm	0	f	\N	\N	t	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	0	f	f	retail Realm	f	client-secret	\N	\N	\N	t	f	f	f
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	f	realm-management	0	f	\N	\N	t	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_realm-management}	f	client-secret	\N	\N	\N	t	f	f	f
cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	f	account	0	t	\N	/realms/retail/account/	f	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_account}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
3901e0ab-0ee9-4e21-99b7-35226b768d65	t	f	account-console	0	t	\N	/realms/retail/account/	f	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_account-console}	f	client-secret	${authBaseUrl}	\N	\N	t	f	f	f
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	t	f	broker	0	f	\N	\N	t	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_broker}	f	client-secret	\N	\N	\N	t	f	f	f
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	t	t	retail-app-gateway	0	t	\N		f		f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	-1	t	f	retail-app-gateway	f	client-secret		To generate tokens and process for api getway	\N	t	f	t	f
c2048c7d-dfbf-459c-a021-6f991ec1048d	t	t	security-admin-console	0	t	\N	/admin/master/console/	f	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
c3a87936-538d-4284-bc5c-ee67c0f2f84e	t	t	admin-cli	0	t	\N	\N	f	\N	f	e3151691-3228-4aa4-9232-14a3aea0fa15	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
8681f4ef-83de-45a1-9e5c-af37cee82f47	t	t	security-admin-console	0	t	\N	/admin/retail/console/	f	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_security-admin-console}	f	client-secret	${authAdminUrl}	\N	\N	t	f	f	f
15372b45-4e1e-4984-90cc-ace08f35abc7	t	t	admin-cli	0	t	\N	\N	f	\N	f	2044e284-f44b-4504-a5fc-0c57fb95ecf1	openid-connect	0	f	f	${client_admin-cli}	f	client-secret	\N	\N	\N	f	f	t	f
\.


--
-- Data for Name: client_attributes; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_attributes (client_id, name, value) FROM stdin;
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	post.logout.redirect.uris	+
e6e21d37-0f12-436a-9270-a9e852e60eb0	post.logout.redirect.uris	+
e6e21d37-0f12-436a-9270-a9e852e60eb0	pkce.code.challenge.method	S256
c2048c7d-dfbf-459c-a021-6f991ec1048d	post.logout.redirect.uris	+
c2048c7d-dfbf-459c-a021-6f991ec1048d	pkce.code.challenge.method	S256
cbd8d6a4-4910-4b39-b666-f9ccd939662b	post.logout.redirect.uris	+
3901e0ab-0ee9-4e21-99b7-35226b768d65	post.logout.redirect.uris	+
3901e0ab-0ee9-4e21-99b7-35226b768d65	pkce.code.challenge.method	S256
8681f4ef-83de-45a1-9e5c-af37cee82f47	post.logout.redirect.uris	+
8681f4ef-83de-45a1-9e5c-af37cee82f47	pkce.code.challenge.method	S256
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	oauth2.device.authorization.grant.enabled	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	oidc.ciba.grant.enabled	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	backchannel.logout.session.required	true
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	backchannel.logout.revoke.offline.tokens	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	display.on.consent.screen	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	use.refresh.tokens	true
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	client_credentials.use_refresh_token	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	token.response.type.bearer.lower-case	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	tls.client.certificate.bound.access.tokens	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	require.pushed.authorization.requests	false
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	acr.loa.map	{}
c2048c7d-dfbf-459c-a021-6f991ec1048d	client.use.lightweight.access.token.enabled	true
c3a87936-538d-4284-bc5c-ee67c0f2f84e	client.use.lightweight.access.token.enabled	true
8681f4ef-83de-45a1-9e5c-af37cee82f47	client.use.lightweight.access.token.enabled	true
15372b45-4e1e-4984-90cc-ace08f35abc7	client.use.lightweight.access.token.enabled	true
\.


--
-- Data for Name: client_auth_flow_bindings; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_auth_flow_bindings (client_id, flow_id, binding_name) FROM stdin;
\.


--
-- Data for Name: client_initial_access; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_initial_access (id, realm_id, "timestamp", expiration, count, remaining_count) FROM stdin;
\.


--
-- Data for Name: client_node_registrations; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_node_registrations (client_id, value, name) FROM stdin;
\.


--
-- Data for Name: client_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_scope (id, name, realm_id, description, protocol) FROM stdin;
77d75afc-ab4d-47c1-adc5-cbc7566ad11e	offline_access	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect built-in scope: offline_access	openid-connect
68be91cd-b215-48fc-b073-fc65c46ece52	role_list	e3151691-3228-4aa4-9232-14a3aea0fa15	SAML role list	saml
305b0628-2d59-4d42-a5ab-9a4fc2455539	profile	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect built-in scope: profile	openid-connect
4c094a76-9555-4931-ba88-9c6782f642e7	email	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect built-in scope: email	openid-connect
0f55709b-6201-402e-9d92-8eafc73c7017	address	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect built-in scope: address	openid-connect
b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	phone	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect built-in scope: phone	openid-connect
e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	roles	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect scope for add user roles to the access token	openid-connect
f83b4e5f-5622-4362-b2be-358da0bfd3ec	web-origins	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect scope for add allowed web origins to the access token	openid-connect
f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	microprofile-jwt	e3151691-3228-4aa4-9232-14a3aea0fa15	Microprofile - JWT built-in scope	openid-connect
b2fbfb88-8d75-4b07-917a-9bc94f983541	acr	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
927682e7-8a46-457b-a643-315a68dc54a8	offline_access	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect built-in scope: offline_access	openid-connect
002dc7f0-6f04-44d9-ae6e-559f1884106b	role_list	2044e284-f44b-4504-a5fc-0c57fb95ecf1	SAML role list	saml
2614db29-c42d-43c6-8775-0fcd89b72ebb	profile	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect built-in scope: profile	openid-connect
9cfad69a-e30f-4f34-a64d-2ef70386bbbc	email	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect built-in scope: email	openid-connect
4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	address	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect built-in scope: address	openid-connect
0bd42dc1-6bc3-4e68-8327-aeccec7f185a	phone	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect built-in scope: phone	openid-connect
12420548-ab78-44a3-814a-5322c5b01aa6	roles	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect scope for add user roles to the access token	openid-connect
ab506a43-3d06-4e7d-8e56-c3380315572a	web-origins	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect scope for add allowed web origins to the access token	openid-connect
8082d742-f8ee-4d1d-ac3c-fa63d635e32e	microprofile-jwt	2044e284-f44b-4504-a5fc-0c57fb95ecf1	Microprofile - JWT built-in scope	openid-connect
39c0ec50-1107-4746-8759-4b018c09df23	acr	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect scope for add acr (authentication context class reference) to the token	openid-connect
62a32603-f77c-4540-a6dc-d9730b2440a8	basic	e3151691-3228-4aa4-9232-14a3aea0fa15	OpenID Connect scope for add all basic claims to the token	openid-connect
8e31c01a-d92c-4e8f-bf27-2cb76b48b697	basic	2044e284-f44b-4504-a5fc-0c57fb95ecf1	OpenID Connect scope for add all basic claims to the token	openid-connect
\.


--
-- Data for Name: client_scope_attributes; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_scope_attributes (scope_id, value, name) FROM stdin;
77d75afc-ab4d-47c1-adc5-cbc7566ad11e	true	display.on.consent.screen
77d75afc-ab4d-47c1-adc5-cbc7566ad11e	${offlineAccessScopeConsentText}	consent.screen.text
68be91cd-b215-48fc-b073-fc65c46ece52	true	display.on.consent.screen
68be91cd-b215-48fc-b073-fc65c46ece52	${samlRoleListScopeConsentText}	consent.screen.text
305b0628-2d59-4d42-a5ab-9a4fc2455539	true	display.on.consent.screen
305b0628-2d59-4d42-a5ab-9a4fc2455539	${profileScopeConsentText}	consent.screen.text
305b0628-2d59-4d42-a5ab-9a4fc2455539	true	include.in.token.scope
4c094a76-9555-4931-ba88-9c6782f642e7	true	display.on.consent.screen
4c094a76-9555-4931-ba88-9c6782f642e7	${emailScopeConsentText}	consent.screen.text
4c094a76-9555-4931-ba88-9c6782f642e7	true	include.in.token.scope
0f55709b-6201-402e-9d92-8eafc73c7017	true	display.on.consent.screen
0f55709b-6201-402e-9d92-8eafc73c7017	${addressScopeConsentText}	consent.screen.text
0f55709b-6201-402e-9d92-8eafc73c7017	true	include.in.token.scope
b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	true	display.on.consent.screen
b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	${phoneScopeConsentText}	consent.screen.text
b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	true	include.in.token.scope
e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	true	display.on.consent.screen
e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	${rolesScopeConsentText}	consent.screen.text
e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	false	include.in.token.scope
f83b4e5f-5622-4362-b2be-358da0bfd3ec	false	display.on.consent.screen
f83b4e5f-5622-4362-b2be-358da0bfd3ec		consent.screen.text
f83b4e5f-5622-4362-b2be-358da0bfd3ec	false	include.in.token.scope
f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	false	display.on.consent.screen
f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	true	include.in.token.scope
b2fbfb88-8d75-4b07-917a-9bc94f983541	false	display.on.consent.screen
b2fbfb88-8d75-4b07-917a-9bc94f983541	false	include.in.token.scope
927682e7-8a46-457b-a643-315a68dc54a8	true	display.on.consent.screen
927682e7-8a46-457b-a643-315a68dc54a8	${offlineAccessScopeConsentText}	consent.screen.text
002dc7f0-6f04-44d9-ae6e-559f1884106b	true	display.on.consent.screen
002dc7f0-6f04-44d9-ae6e-559f1884106b	${samlRoleListScopeConsentText}	consent.screen.text
2614db29-c42d-43c6-8775-0fcd89b72ebb	true	display.on.consent.screen
2614db29-c42d-43c6-8775-0fcd89b72ebb	${profileScopeConsentText}	consent.screen.text
2614db29-c42d-43c6-8775-0fcd89b72ebb	true	include.in.token.scope
9cfad69a-e30f-4f34-a64d-2ef70386bbbc	true	display.on.consent.screen
9cfad69a-e30f-4f34-a64d-2ef70386bbbc	${emailScopeConsentText}	consent.screen.text
9cfad69a-e30f-4f34-a64d-2ef70386bbbc	true	include.in.token.scope
4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	true	display.on.consent.screen
4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	${addressScopeConsentText}	consent.screen.text
4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	true	include.in.token.scope
0bd42dc1-6bc3-4e68-8327-aeccec7f185a	true	display.on.consent.screen
0bd42dc1-6bc3-4e68-8327-aeccec7f185a	${phoneScopeConsentText}	consent.screen.text
0bd42dc1-6bc3-4e68-8327-aeccec7f185a	true	include.in.token.scope
12420548-ab78-44a3-814a-5322c5b01aa6	true	display.on.consent.screen
12420548-ab78-44a3-814a-5322c5b01aa6	${rolesScopeConsentText}	consent.screen.text
12420548-ab78-44a3-814a-5322c5b01aa6	false	include.in.token.scope
ab506a43-3d06-4e7d-8e56-c3380315572a	false	display.on.consent.screen
ab506a43-3d06-4e7d-8e56-c3380315572a		consent.screen.text
ab506a43-3d06-4e7d-8e56-c3380315572a	false	include.in.token.scope
8082d742-f8ee-4d1d-ac3c-fa63d635e32e	false	display.on.consent.screen
8082d742-f8ee-4d1d-ac3c-fa63d635e32e	true	include.in.token.scope
39c0ec50-1107-4746-8759-4b018c09df23	false	display.on.consent.screen
39c0ec50-1107-4746-8759-4b018c09df23	false	include.in.token.scope
62a32603-f77c-4540-a6dc-d9730b2440a8	false	display.on.consent.screen
62a32603-f77c-4540-a6dc-d9730b2440a8	false	include.in.token.scope
8e31c01a-d92c-4e8f-bf27-2cb76b48b697	false	display.on.consent.screen
8e31c01a-d92c-4e8f-bf27-2cb76b48b697	false	include.in.token.scope
\.


--
-- Data for Name: client_scope_client; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_scope_client (client_id, scope_id, default_scope) FROM stdin;
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	4c094a76-9555-4931-ba88-9c6782f642e7	t
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	0f55709b-6201-402e-9d92-8eafc73c7017	f
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
e6e21d37-0f12-436a-9270-a9e852e60eb0	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	4c094a76-9555-4931-ba88-9c6782f642e7	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
e6e21d37-0f12-436a-9270-a9e852e60eb0	0f55709b-6201-402e-9d92-8eafc73c7017	f
e6e21d37-0f12-436a-9270-a9e852e60eb0	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
e6e21d37-0f12-436a-9270-a9e852e60eb0	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
c3a87936-538d-4284-bc5c-ee67c0f2f84e	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	4c094a76-9555-4931-ba88-9c6782f642e7	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
c3a87936-538d-4284-bc5c-ee67c0f2f84e	0f55709b-6201-402e-9d92-8eafc73c7017	f
c3a87936-538d-4284-bc5c-ee67c0f2f84e	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
c3a87936-538d-4284-bc5c-ee67c0f2f84e	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
279e094a-e787-4139-b397-1ed01d1fd55d	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
279e094a-e787-4139-b397-1ed01d1fd55d	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
279e094a-e787-4139-b397-1ed01d1fd55d	4c094a76-9555-4931-ba88-9c6782f642e7	t
279e094a-e787-4139-b397-1ed01d1fd55d	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
279e094a-e787-4139-b397-1ed01d1fd55d	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
279e094a-e787-4139-b397-1ed01d1fd55d	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
279e094a-e787-4139-b397-1ed01d1fd55d	0f55709b-6201-402e-9d92-8eafc73c7017	f
279e094a-e787-4139-b397-1ed01d1fd55d	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
279e094a-e787-4139-b397-1ed01d1fd55d	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
edb8f59e-09f7-478e-b587-5da906e30d62	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
edb8f59e-09f7-478e-b587-5da906e30d62	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
edb8f59e-09f7-478e-b587-5da906e30d62	4c094a76-9555-4931-ba88-9c6782f642e7	t
edb8f59e-09f7-478e-b587-5da906e30d62	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
edb8f59e-09f7-478e-b587-5da906e30d62	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
edb8f59e-09f7-478e-b587-5da906e30d62	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
edb8f59e-09f7-478e-b587-5da906e30d62	0f55709b-6201-402e-9d92-8eafc73c7017	f
edb8f59e-09f7-478e-b587-5da906e30d62	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
edb8f59e-09f7-478e-b587-5da906e30d62	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
c2048c7d-dfbf-459c-a021-6f991ec1048d	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	4c094a76-9555-4931-ba88-9c6782f642e7	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
c2048c7d-dfbf-459c-a021-6f991ec1048d	0f55709b-6201-402e-9d92-8eafc73c7017	f
c2048c7d-dfbf-459c-a021-6f991ec1048d	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
c2048c7d-dfbf-459c-a021-6f991ec1048d	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
cbd8d6a4-4910-4b39-b666-f9ccd939662b	12420548-ab78-44a3-814a-5322c5b01aa6	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	39c0ec50-1107-4746-8759-4b018c09df23	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	ab506a43-3d06-4e7d-8e56-c3380315572a	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
cbd8d6a4-4910-4b39-b666-f9ccd939662b	927682e7-8a46-457b-a643-315a68dc54a8	f
cbd8d6a4-4910-4b39-b666-f9ccd939662b	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
cbd8d6a4-4910-4b39-b666-f9ccd939662b	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
3901e0ab-0ee9-4e21-99b7-35226b768d65	12420548-ab78-44a3-814a-5322c5b01aa6	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	39c0ec50-1107-4746-8759-4b018c09df23	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	ab506a43-3d06-4e7d-8e56-c3380315572a	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
3901e0ab-0ee9-4e21-99b7-35226b768d65	927682e7-8a46-457b-a643-315a68dc54a8	f
3901e0ab-0ee9-4e21-99b7-35226b768d65	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
3901e0ab-0ee9-4e21-99b7-35226b768d65	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
15372b45-4e1e-4984-90cc-ace08f35abc7	12420548-ab78-44a3-814a-5322c5b01aa6	t
15372b45-4e1e-4984-90cc-ace08f35abc7	39c0ec50-1107-4746-8759-4b018c09df23	t
15372b45-4e1e-4984-90cc-ace08f35abc7	ab506a43-3d06-4e7d-8e56-c3380315572a	t
15372b45-4e1e-4984-90cc-ace08f35abc7	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
15372b45-4e1e-4984-90cc-ace08f35abc7	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
15372b45-4e1e-4984-90cc-ace08f35abc7	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
15372b45-4e1e-4984-90cc-ace08f35abc7	927682e7-8a46-457b-a643-315a68dc54a8	f
15372b45-4e1e-4984-90cc-ace08f35abc7	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
15372b45-4e1e-4984-90cc-ace08f35abc7	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	12420548-ab78-44a3-814a-5322c5b01aa6	t
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	39c0ec50-1107-4746-8759-4b018c09df23	t
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	ab506a43-3d06-4e7d-8e56-c3380315572a	t
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	927682e7-8a46-457b-a643-315a68dc54a8	f
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
966d9364-91fe-4f6c-bc1c-fc4c9de4243b	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	12420548-ab78-44a3-814a-5322c5b01aa6	t
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	39c0ec50-1107-4746-8759-4b018c09df23	t
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	ab506a43-3d06-4e7d-8e56-c3380315572a	t
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	927682e7-8a46-457b-a643-315a68dc54a8	f
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
5bb532ad-25c6-4b2f-b98d-e60ca794dcba	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
8681f4ef-83de-45a1-9e5c-af37cee82f47	12420548-ab78-44a3-814a-5322c5b01aa6	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	39c0ec50-1107-4746-8759-4b018c09df23	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	ab506a43-3d06-4e7d-8e56-c3380315572a	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
8681f4ef-83de-45a1-9e5c-af37cee82f47	927682e7-8a46-457b-a643-315a68dc54a8	f
8681f4ef-83de-45a1-9e5c-af37cee82f47	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
8681f4ef-83de-45a1-9e5c-af37cee82f47	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	12420548-ab78-44a3-814a-5322c5b01aa6	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	39c0ec50-1107-4746-8759-4b018c09df23	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	ab506a43-3d06-4e7d-8e56-c3380315572a	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	927682e7-8a46-457b-a643-315a68dc54a8	f
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	62a32603-f77c-4540-a6dc-d9730b2440a8	t
e6e21d37-0f12-436a-9270-a9e852e60eb0	62a32603-f77c-4540-a6dc-d9730b2440a8	t
c3a87936-538d-4284-bc5c-ee67c0f2f84e	62a32603-f77c-4540-a6dc-d9730b2440a8	t
c2048c7d-dfbf-459c-a021-6f991ec1048d	62a32603-f77c-4540-a6dc-d9730b2440a8	t
cbd8d6a4-4910-4b39-b666-f9ccd939662b	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
3901e0ab-0ee9-4e21-99b7-35226b768d65	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
15372b45-4e1e-4984-90cc-ace08f35abc7	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
8681f4ef-83de-45a1-9e5c-af37cee82f47	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
\.


--
-- Data for Name: client_scope_role_mapping; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.client_scope_role_mapping (scope_id, role_id) FROM stdin;
77d75afc-ab4d-47c1-adc5-cbc7566ad11e	111a41c3-8866-4169-9fec-12c0685921d2
927682e7-8a46-457b-a643-315a68dc54a8	abd709c0-08e2-4f7a-85b6-66a4eb3acfbb
\.


--
-- Data for Name: component; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.component (id, name, parent_id, provider_id, provider_type, realm_id, sub_type) FROM stdin;
24405373-2024-4dbe-ab78-492b9a370cce	Trusted Hosts	e3151691-3228-4aa4-9232-14a3aea0fa15	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
d8c29dd4-7e65-4869-9dfc-bf430f661af1	Consent Required	e3151691-3228-4aa4-9232-14a3aea0fa15	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
adb7ea98-88d6-46f4-a6a3-43d09737615a	Full Scope Disabled	e3151691-3228-4aa4-9232-14a3aea0fa15	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
54185fbd-d4eb-4d93-b09a-8e603bbbf4f9	Max Clients Limit	e3151691-3228-4aa4-9232-14a3aea0fa15	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
3e9a43c9-dee7-479f-b45b-bbdda6689c4c	Allowed Protocol Mapper Types	e3151691-3228-4aa4-9232-14a3aea0fa15	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
fe3e41d4-b2e7-423d-98ca-8101e23385cf	Allowed Client Scopes	e3151691-3228-4aa4-9232-14a3aea0fa15	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	anonymous
eecfa975-9a91-4a59-a0e7-ce09b333ae1d	Allowed Protocol Mapper Types	e3151691-3228-4aa4-9232-14a3aea0fa15	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	authenticated
b5828a85-99cf-48e8-af35-14ea3e0a7635	Allowed Client Scopes	e3151691-3228-4aa4-9232-14a3aea0fa15	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	authenticated
25b227c5-193a-4e0f-a52c-dca08d3ac193	rsa-generated	e3151691-3228-4aa4-9232-14a3aea0fa15	rsa-generated	org.keycloak.keys.KeyProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
71144e12-ec61-44e2-acb7-1279d406f20e	rsa-enc-generated	e3151691-3228-4aa4-9232-14a3aea0fa15	rsa-enc-generated	org.keycloak.keys.KeyProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
4e68011d-0092-4ea4-bb59-5ce3e6c63c3b	hmac-generated	e3151691-3228-4aa4-9232-14a3aea0fa15	hmac-generated	org.keycloak.keys.KeyProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
c643a445-1900-4a79-9a5d-b3dba732dbaf	aes-generated	e3151691-3228-4aa4-9232-14a3aea0fa15	aes-generated	org.keycloak.keys.KeyProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
6fdf506f-0b88-4085-beaf-ec56812ee7de	rsa-generated	2044e284-f44b-4504-a5fc-0c57fb95ecf1	rsa-generated	org.keycloak.keys.KeyProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
cc207cf8-2b97-4927-bb74-0f1b0fc83d14	rsa-enc-generated	2044e284-f44b-4504-a5fc-0c57fb95ecf1	rsa-enc-generated	org.keycloak.keys.KeyProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
9fb27f80-0e8f-4b9a-8c4d-5f7aa632912a	hmac-generated	2044e284-f44b-4504-a5fc-0c57fb95ecf1	hmac-generated	org.keycloak.keys.KeyProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
e3286bf0-2651-4e90-93d0-94f1f2dc3bb2	aes-generated	2044e284-f44b-4504-a5fc-0c57fb95ecf1	aes-generated	org.keycloak.keys.KeyProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
85a36038-e8db-475d-85fc-e3674e17ebe6	Trusted Hosts	2044e284-f44b-4504-a5fc-0c57fb95ecf1	trusted-hosts	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
c508906a-3ba1-4995-a1af-a817837366e9	Consent Required	2044e284-f44b-4504-a5fc-0c57fb95ecf1	consent-required	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
6bfc1361-f611-4a98-8966-d47408b51e7f	Full Scope Disabled	2044e284-f44b-4504-a5fc-0c57fb95ecf1	scope	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
52e8e5f2-def6-4dcd-b073-abe12ff06bed	Max Clients Limit	2044e284-f44b-4504-a5fc-0c57fb95ecf1	max-clients	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
87b938ac-1620-413b-8876-407c10af597f	Allowed Protocol Mapper Types	2044e284-f44b-4504-a5fc-0c57fb95ecf1	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
5267f57b-1866-4c26-8ae0-9fee37b77e8d	Allowed Client Scopes	2044e284-f44b-4504-a5fc-0c57fb95ecf1	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	anonymous
de2b18e8-d868-49a5-8be1-ccdc8997cf54	Allowed Protocol Mapper Types	2044e284-f44b-4504-a5fc-0c57fb95ecf1	allowed-protocol-mappers	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	authenticated
51043fda-3561-4b1e-b41a-903a52d3d395	Allowed Client Scopes	2044e284-f44b-4504-a5fc-0c57fb95ecf1	allowed-client-templates	org.keycloak.services.clientregistration.policy.ClientRegistrationPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	authenticated
11b41f88-d868-4d77-808c-cc1f1961b783	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	declarative-user-profile	org.keycloak.userprofile.UserProfileProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
cd60ee5d-1031-4586-a889-f60549e45711	hmac-generated-hs512	e3151691-3228-4aa4-9232-14a3aea0fa15	hmac-generated	org.keycloak.keys.KeyProvider	e3151691-3228-4aa4-9232-14a3aea0fa15	\N
bdd4850c-06d5-4e89-926a-dd51d403e5be	\N	2044e284-f44b-4504-a5fc-0c57fb95ecf1	declarative-user-profile	org.keycloak.userprofile.UserProfileProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
bb6c03ed-5fe6-49ee-ab1a-daa3a4e563fc	hmac-generated-hs512	2044e284-f44b-4504-a5fc-0c57fb95ecf1	hmac-generated	org.keycloak.keys.KeyProvider	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N
\.


--
-- Data for Name: component_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.component_config (id, component_id, name, value) FROM stdin;
21f7292d-48aa-4db3-877d-a8c3c81699cc	fe3e41d4-b2e7-423d-98ca-8101e23385cf	allow-default-scopes	true
8e1bff0e-b07f-442e-98b3-f9690581023b	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
51a9da64-b822-4ccf-a5bf-1f2a25ceeaef	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	oidc-address-mapper
cc7e1db9-c713-4990-a2da-d7abc9378ab5	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
e1a8a474-2040-4e18-8fe1-57e279bdaea2	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	saml-user-property-mapper
105ffbb5-de57-4d82-b77d-39628c1ab3d3	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	oidc-full-name-mapper
5115188e-5246-4397-92d5-8bb55825a639	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	saml-role-list-mapper
ed5f67b4-d80f-4deb-abe6-3321c8c9013a	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
f18282c9-b4f5-4c0a-8611-0f8c243af595	eecfa975-9a91-4a59-a0e7-ce09b333ae1d	allowed-protocol-mapper-types	saml-user-attribute-mapper
581f543f-1fee-448f-9ad2-5ee2e6942adb	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	oidc-address-mapper
ff1a8325-c4e1-478b-95da-d304d13177db	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
71feb27f-2f9a-4899-bb80-7402ae452540	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	oidc-full-name-mapper
905bd4e6-ee17-4efc-9625-7e269d616676	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	saml-user-attribute-mapper
9c27a9d7-c271-4f57-8fa6-2bf817ec1ecb	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
ee98b2bd-0175-4f18-974e-0eaebea169ad	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
5737dea5-71c5-4438-85ae-9d52cc6e45c7	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	saml-role-list-mapper
665aa296-46c1-4d5a-b1c7-ee8c7d8247ce	3e9a43c9-dee7-479f-b45b-bbdda6689c4c	allowed-protocol-mapper-types	saml-user-property-mapper
f6ada3cc-3c50-4bdf-a12a-da2af54acf55	24405373-2024-4dbe-ab78-492b9a370cce	host-sending-registration-request-must-match	true
91aeae90-2522-4e77-80be-9b4f847c2790	24405373-2024-4dbe-ab78-492b9a370cce	client-uris-must-match	true
52e8b6b5-a135-4e7a-9a1a-ebc8b21a8246	54185fbd-d4eb-4d93-b09a-8e603bbbf4f9	max-clients	200
91c87212-8d84-49c3-9a53-95240e5e50af	b5828a85-99cf-48e8-af35-14ea3e0a7635	allow-default-scopes	true
e9537633-ae87-4ac9-913d-a4fdd5205cf7	c643a445-1900-4a79-9a5d-b3dba732dbaf	priority	100
c2c2e41d-36e6-4989-970e-f2729c250dd5	c643a445-1900-4a79-9a5d-b3dba732dbaf	secret	RQB4zztH0oNuy3pI3YoxGA
e20937a9-9543-4eef-aa0b-d757fdbdf204	c643a445-1900-4a79-9a5d-b3dba732dbaf	kid	6a9d62d8-52f4-45f9-816a-a2b03e07d8ea
52fd4e32-8fa7-4eb7-969d-eaa4c4147ce1	4e68011d-0092-4ea4-bb59-5ce3e6c63c3b	algorithm	HS256
2fc8243a-69f6-4368-8899-0f795e2844a2	4e68011d-0092-4ea4-bb59-5ce3e6c63c3b	secret	HG87vRfbrw9-SmoM3lQeoh9m8un1mswbCnagoSBq2o66tri0NZSzREeC2owZK238nuQh-foXlyWH3fP9-8WQ8A
d40b57ec-9930-400c-b6ee-919281f3f20f	4e68011d-0092-4ea4-bb59-5ce3e6c63c3b	kid	ca0672a8-e26d-453c-9d4b-a93321de6b8b
1e98e048-3966-4189-aba7-5f2618b92f7b	4e68011d-0092-4ea4-bb59-5ce3e6c63c3b	priority	100
4fcdf387-7f3d-4bb9-9bf7-126391c0a5e8	25b227c5-193a-4e0f-a52c-dca08d3ac193	certificate	MIICmzCCAYMCBgGiEL5EXDANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjYxMTI1MDMyNTM0WhcNMzYxMTI1MDMyNzE0WjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQCfPHPKKK/eB6Z4iWnEimX2RWXHys2Pb5+cuSRnULWgEMC3/dZxqFfVCaOsgZ9QkJ8tCTTSCkVXxp28iwPWffldJ26OKAfzAYTbBoRu4+0F1t58tUh+26JfaVE4vN8peU4OBLOe+jBqlfPeBQUkufQpwokr4BIQy0Xp4qzqX5xic78yxBWlcI8Y5N8vOOIUYLLd9lBnhT/gebucXk7XlLXuBk6DE8JmzyubvMO7wjgJLrpIubW3PKDYhnHwkAlAigiD7fsPdLCVkU1hLtPFycnDXQq/YbCDrYKfGgUY3dY1ZVUtSVzbjv0A+0cPe/6XNv8aS8t5taG8GR0rMnLkqfHNAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAAy9cEHXdT3ZLYGPv0cMgUSQU+IyJsPedOjVmvyxtSh4TCNVof/3PfVY217aH2IJITeE1kNwj/zacqPyTFeyI4AVK2VrDXInFMb+Yc/o53GTy4Tac9DWraXqRkwC8iJniXa/imwix8DuLu+TaZOM2iBRY8Ag+bay308sxgv08LeVbwZKLgfSWSMJc/Y054P3FVq5NjDgtSBOiGZsnsRDq8f0C/fSj5Z8/Dj/ZLeM5Fqge6zP2t+9rPZtiW6LZOTKDMTV+Kc7kdWvZXspA7YzLo+R3Am72hxaOgodn/HnPXA6kDawNMuC/KPhbw6UsurVtKNQqzdH65JWl9CL5ZPwUnI=
37a3e60f-a89a-4e79-9b01-bc2456057216	25b227c5-193a-4e0f-a52c-dca08d3ac193	priority	100
f6bd5a6a-b239-416b-b37d-a52917d0c418	25b227c5-193a-4e0f-a52c-dca08d3ac193	privateKey	MIIEowIBAAKCAQEAnzxzyiiv3gemeIlpxIpl9kVlx8rNj2+fnLkkZ1C1oBDAt/3WcahX1QmjrIGfUJCfLQk00gpFV8advIsD1n35XSdujigH8wGE2waEbuPtBdbefLVIftuiX2lROLzfKXlODgSznvowapXz3gUFJLn0KcKJK+ASEMtF6eKs6l+cYnO/MsQVpXCPGOTfLzjiFGCy3fZQZ4U/4Hm7nF5O15S17gZOgxPCZs8rm7zDu8I4CS66SLm1tzyg2IZx8JAJQIoIg+37D3SwlZFNYS7TxcnJw10Kv2Gwg62CnxoFGN3WNWVVLUlc2479APtHD3v+lzb/GkvLebWhvBkdKzJy5KnxzQIDAQABAoIBAAFVud0x4Az554NjhhSRYyiAUe428Z784XTWD32+FluxQovBdHYBhvKuR9PLtD1NjRCfVdBFX/w5ozJgG4gFiGYC6LgZknPF8oW0hVEwhJjmCp4SzNRQ2D+Cua+LwX/g+Gnu4oOX+6+Qe5nWMG/QM68uXSCD2oihb5tabxJMDWPhc+teRDx3neUm8mMKBSCGliZ2tfPfZ8XrFnmMQF/5ueSbRo1jHNev+Mq9oTKyNS0tZXfw5vUh5eiqsVdX6gROVGY9lmKLRzrxbWPknYYSaf/Bzb87E/wKWDCA0oVLXftaBl/yNsx02PryTGkYGss47ZaFJNYDwrev1xDTakKCnEECgYEAzqakYtvkZm2MzOiIi5FbSwa7cG2wxjHyis/ht7Vtolo+3GOXM6/CeM8BPBFm5zsPIiQO2FdXkC7j/6Wu0/udi4J8XgXxO3YGcXnK+UmIdMJGfVR67Ky7x02TmjwHcU0vrgGRkVbnGRysg/WR8erwmajcTdWXwJl2F0YQjAEUisECgYEAxUMpt83TjK1qKNDKyZW1yu+CLIF1t0FSvFfbEXpGBlvEgmfvNkHpYKxq4RiecPXuCKaRDPy17t3GlrATYaqtJ2rs4w3lv73U9YyflhEti5N2AfGU1lLFn7KTAQzI4q7s8IZB8MhnHeJp6+gqPS5X5FPJ0ptEqbniKR1oOSrWZg0CgYADn35QUWSeuxr12LnUIJdGKHcO0I2B3AxRjLV7YA3tA8IIYSKcgF9beN2frPpt4WYxhgpQlq9tUrUinUgEZWvsrzv49ge1sCsKwETju/tNeL59ogaJsbmVE/IbiSPkQ6MrXNGth6WDljIcGikV4bWYLBK4tp7zfH1KiSrvGXG/wQKBgQC1obnv/B0mEycEnfua0baqPQ5nXGy/Z+5+bYbQ+P0xLZ4rVPf1xYrV8OwYh0qcSFX8sSIuCyKZ5qrMZSPzcewtt06XYlyByJEl522qB/cf5Y9rCr44+c3t1cd12AfAccDJV1WwF1abNbbB+Ourmdhj7KKQwVbf0MBliyZEPSVcoQKBgH95O3llccE8ITfavS9B9cKyWNw0XwbrpmRJVeHs0boCttPAKaw4Aks5zmxBXE1V+1pUJGKERILUonarw8QxVqLiKpW/nZSwx3IMsD5Mvs8YMW0TIEOHtuB1tc2JCWSGjuD66kzSJF4jlR8HDOMDV3KHfRyYJ3pArDa/OhKi7PAb
0053043b-be5a-4fd9-9281-ee23bcf2194f	25b227c5-193a-4e0f-a52c-dca08d3ac193	keyUse	SIG
3e917702-0de7-486e-a8b9-c915db3b8cb2	71144e12-ec61-44e2-acb7-1279d406f20e	priority	100
f9bfb2ad-ee3a-47df-905c-7a2e758bfa1a	71144e12-ec61-44e2-acb7-1279d406f20e	algorithm	RSA-OAEP
1df8b05d-7104-4cb5-9308-0c7d5d28c3f8	cd60ee5d-1031-4586-a889-f60549e45711	secret	dtgb_VmCIdCL2udvWFKm6WjMnwTsr8r5RxqHl3NpIY9NJ_A0kKV5jYvpRSCdyMKpCgbWKUOBL-LCkiAl0rt2H3EM-yf_HEuNDHZqbTM6L3GzRnPGJbdpd6PjZZxYSBRPkqx9LgR52Tl6CT5hxzFbkIST8YCidAO9cw0PMQJ_6UA
9385385c-50c9-487b-ac6d-0e03ca074dd7	cd60ee5d-1031-4586-a889-f60549e45711	kid	f09d8306-9bc7-4f91-bc63-7af76a932a3b
287d3759-4028-49a2-8fe4-51acafa8d462	bb6c03ed-5fe6-49ee-ab1a-daa3a4e563fc	secret	6gcGEY9FQWFBgTlmwhhwG2mWJKymWezFMQnnc_2phwybnJWm6GtDXuyJkAF2RQ8maieNHq8bN3Z2bIveHiO2T_7t1Gcil5z5CsKAB7s5RJV1ZBES9-sb_jV197ZS5BJVhFOkpLvE8FZQ-MVJ97fgNEC_SnD3QIJzlJESk7eQDcM
73dadf9e-4f37-42fd-be55-be24851729e3	71144e12-ec61-44e2-acb7-1279d406f20e	certificate	MIICmzCCAYMCBgGiEL5JHDANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZtYXN0ZXIwHhcNMjYxMTI1MDMyNTM1WhcNMzYxMTI1MDMyNzE1WjARMQ8wDQYDVQQDDAZtYXN0ZXIwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDDNPX0zlKfV4wdaYCMMyqQpDpFIqbM7iSx4fsu8MOFIo7UMswL7eSOMycCu2tm7C9qaVh0/xWIH2/ufnusJHt/GF3P3FyknuZ7DYiAoKWZAaphC53cTzAIZsKusCphjLY7zFW1rITYu+w1r2l7jNpKmwceSnibceEwgw0vuOTWTYrAjpYCtWd/rbGr96xP+NFLGsBU6l+Fh531GpFVuerYbvMUbiaCgOefTmG4UajfWW8uonAF+jeDEjzGMlvbS7mgtTwsQ5MELJ4pgQse7hfcEjUjaptMeQLR3dsqPMiVrqT+NmlS3Zvwzt/gxK7kuVlqYoxc/8AFgQp8MA2gsuzLAgMBAAEwDQYJKoZIhvcNAQELBQADggEBAI72UDe8q2gxun6qCK8pCiWx6DIPQyuKSks2J7CS5MOMqrpKyQKoUBVfOrvmmXGZrGFJs/6vq2dLeV/XgDfdIO3AiI6/l295SBwGsJIGkWPfN0WGa9mKGa90OcxshC/wmq0L5eVdcHT34I1tZfTUmxKpWUDcIGSOUZhB9YR1yY/D9OJJzEI7dLqXSlDEHvjCH0/+JjWpkcvQj2iZmkXz9DK4MlNsbdvabYUFFP0/URQKMIi2krc4nR21muIZ3NjIEpO8AmkTcxz5NR5oTLIiVUMmNacXOFAHE3bc1ikGc4E1fvg7h3UpEKTpdyks6+nCPsRTXNZ8PiTj3PncCJ73Hwg=
2216a3d7-7d9c-4e2f-a196-a8e1f40ea1b9	71144e12-ec61-44e2-acb7-1279d406f20e	keyUse	ENC
a175010c-84f2-4f64-aeae-6e651cbe6c4d	71144e12-ec61-44e2-acb7-1279d406f20e	privateKey	MIIEowIBAAKCAQEAwzT19M5Sn1eMHWmAjDMqkKQ6RSKmzO4kseH7LvDDhSKO1DLMC+3kjjMnArtrZuwvamlYdP8ViB9v7n57rCR7fxhdz9xcpJ7mew2IgKClmQGqYQud3E8wCGbCrrAqYYy2O8xVtayE2LvsNa9pe4zaSpsHHkp4m3HhMIMNL7jk1k2KwI6WArVnf62xq/esT/jRSxrAVOpfhYed9RqRVbnq2G7zFG4mgoDnn05huFGo31lvLqJwBfo3gxI8xjJb20u5oLU8LEOTBCyeKYELHu4X3BI1I2qbTHkC0d3bKjzIla6k/jZpUt2b8M7f4MSu5LlZamKMXP/ABYEKfDANoLLsywIDAQABAoIBABWVT/0603jUbGS+IF1KtPycI+iL/ccFLQp7/X1XAo9AXxbIQmED8x7j5Kl71n1hROwuQf5hoTGqpCzJpbFGsV7qmfNxySPXK+L+1Tu/nL+vpvUm8dPaROnQ5C/+FhmGE4obZtNOWWaV/0vU8sPwiBxH9YAHD5HEWXfh2D3muBVCTnucWMjC9gb209nWUVNdmOoPOLzrqxmM1sTEwMw3BW1ON5sOXgtRUTsIm6hPv2jAj8nN/oBRtvcZi0LgMsgItPnXs9Ws/rMW13IfSq8OM+bMaAyTenCoU6P5DoYyWKazRph241exCnLcNSaGNwvcNBIHGQyLAMb5tGBG1tymOqECgYEA5BhYnTshcp1EL4wjpANOahpEWKLXtPFJk0LdYJO6Q+CbTLjOAtpgGK/c/Ljvp+BcoaAKqlbUCOxXd4K7EL7SeF9IKGqibDGSIFOEjssYVgFeY2gNCbQDJtskBptFxj6tOtJnh8kssFfOdsZSV99mORna++qocPYNOSx+Nt1tRuECgYEA2xaYs9TIR8rh23WwglxUtWLSwvUMW//l33GfGLw2CUb27dMjgbg5tSyIU/1QRE3BLYt30W0HdZDCNlS+SZP2dGkGC6uaG6BULf5aYqGKD3jdj1xt93rK0KRa7kZhTUhpTRG2W5LB0f5WXyBedwCwEs4JLYa63dHf43KRj5rJpSsCgYAFRdbOk65bQu1vl/K++OCYLVFFJ0aLRUSpJdOORvv4U7njVSZWBIxSJcabBP9tRw99IQD+HRG7vxLqjVgbs/2TkMhPPt/QVnkFTEj1MBa47kErVR1wCvxDqq8zg+ViBtLkWDbSecERtoXsUvtWUrC/Qyy/xBXuvpFhr/ie9hFvoQKBgQDSqR+bivYpUgNqKffW4UDySFuv6kBAFgbKm04HUrICqaG1fFef26xhcLiFSgVsJ/ef+4LydIu/l7mm1EVEKmnH9VRC1HYSKk/HCdOPExTVW7pupsl2NTPe+qoUgsf8r6vQ1z8pPivv50bVoSIz+w1Sh5p7lBkKQUuuP/OGyacqkQKBgDQ/dhhc2cYpbzfkMBP2woYHApGZIY3l2luyKuCW9NuwyeP9OpUnUNOUsLCsDKWDh6Tqdj/933pQwzYrOKtm+VKBtdm3oQ8SICvoq6xZv3ZCBIrRjO03wmB28T2l5lt5CCumXZlQevEgIDks45IW8oI1DIxCXlzL8TpRTwnCJooS
0ccd9726-8c99-4ec3-ab8e-67a2c87e3efe	9fb27f80-0e8f-4b9a-8c4d-5f7aa632912a	priority	100
a107895f-133f-412e-b15c-87b28c21d4e5	9fb27f80-0e8f-4b9a-8c4d-5f7aa632912a	secret	auDUDZpfhOYibFEx3TVLYGLoQKZ891cJR-7Ax35oyUhBIQ5kMzorYRxIzBrmUrQNW5izMD1kTe6d2L2JolFPcA
241fc15c-fac6-4c77-8d1d-ef681ae1b822	9fb27f80-0e8f-4b9a-8c4d-5f7aa632912a	kid	0311f817-a5a3-4495-a893-a9bc8c08b0f1
be5e7bd8-1328-4fe5-9c64-8bfe7d9ec745	9fb27f80-0e8f-4b9a-8c4d-5f7aa632912a	algorithm	HS256
5607d19a-0c49-4a8f-81b8-ee1bfce5df40	6fdf506f-0b88-4085-beaf-ec56812ee7de	keyUse	SIG
739ba3b2-6299-4ebb-804f-33fd41174602	6fdf506f-0b88-4085-beaf-ec56812ee7de	priority	100
f8da3c4b-eeba-4394-8764-5cca34caf0f9	6fdf506f-0b88-4085-beaf-ec56812ee7de	privateKey	MIIEowIBAAKCAQEAwb52KudJBPQEpiAXIQ1NtN1cBF55JBDQzUMOKJ9o0a8E59ZFJ/ita0uSU4O28JNeHR8YxSl/k9zsjbfnrxZZf4USUrO5TunrMFsm9dY/k6pBvavQCWaKdPxnc7dKmdisz8ZaRDshnadiZEmk0aGpPyARgSD80MrIJn63HP/H3v3/1cM9wzT5CyYZquTU4KGFGvJ8TaDny2oHvEVb9x+wBIvmytg/QKpABxmowJyIHZgiHIlcITNn7lJtmON+y6YvuQf4V0AfJv7IpfP/2dLESbLMLW1rNW0W41s2YhsVEBDklyMO7f7zfzERqDPTfXyYdSw+w3fdL809aBLDXV3S/QIDAQABAoIBAAC21Go5VMDRLIpjvBHnU5L/cI3BASnR13v0GZcLLh4PJTP+6xJU0bkjlQqLVab9jQTPQDZajTylkDSn9G1JbdhhrNY1yLiojdDOlm9lZ089X96a6ePZDTrRvn/DkIo9pFTTS3TLP+y/2CGuwUvGh34n9y7DyRmpjnO1u9tuca9pXwtabV+dvxwLMXFe8kodlyitHb0Aei0PWQ2qlIShzfjgUefzeYH3fV+43O/P3gXCxWqw/iqFmWZ7OyJ6gxVI4VRewdfLv5R9nhfLOlrGuG9L9/7tiil/yz/l/FXZqyyxJjR1zFp2sZfDAMsd/2xPvkjPVZ1wq1leCrqkouDnnf8CgYEA9jpH1bF1NhGZ6XhwDbDtCz0k+h1MGZAKns466kpNaIzOBioIMaKUQ6VXKZzMMmY7DHBreWvF/vhyw07YyKhPRV+I0g0Q5O/8NuyWjw71B8U0m+yeJpvLyLk0agjKT/ADjxDl9rF7MF9Wab/mw9OpoDJQ0TWMuk5VhKuev7v35dcCgYEAyW7v4XM+TCuJZ1hF7RNrl0LV3ViGy8rqU3cz4a7MXYxQaAR2N6MAI2cmX+GBNXDoaA4u3efmDyHyuPCpSuurnMV0Ztlc2a4m29opakFglsfsGph7e5mVSq0EDHJFFLrtWPSMSDYxqH+1qhrjZkqxuAaML/bMv1G3TMupfIPky0sCgYBP2G5a+YTM18BVWVzc07bKojVPdhirYW5QOQgZ2aZodOCKVy75CYOSvBcbw2DkJwqW6g2v/ibim6Z7dyINT6cFFAnGM756vufG18mq8mq67lQ1C/HtCzB2ErjQebFBYs+EoTIxYTRVZ1UaTcSDVCv5ateSQA82ixhoQU7lVgr5WQKBgQDCEazxlBuQPV3bgJOWTuCY0h7Ea/cqvyw2ECGfLM7ezkHlhW70OYn3kfjJ5bSb7VUsc4W57COdrsJwZgVlFlu35hE4yfCIFR6BMNY39hb+Dk2ubfyCX70TPlApQarGxzXHP40sQXJkee5nnhI6ynog58YGrAwlw7ALQCjhux0iswKBgHQlr6Fu3X1z+x06aFnJkb948czZSoooLKpr7wx4P5ZmmZd2PGYMJvC878w1Awn7ZflBcleL/u3S8GDPt9XWNk0h0Lgu9IGleLgGcuylxyEWpz7/vHu2j13ylHwiW5ZC371JMwA76bHg6P3ETS7DkemNXhMTW26nHR4eeME6rWdZ
5c3cdaf6-2ed6-42e0-ba1a-aeba4e5ad4e5	6fdf506f-0b88-4085-beaf-ec56812ee7de	certificate	MIICmzCCAYMCBgGiEMJxiTANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZyZXRhaWwwHhcNMjYxMTI1MDMzMDA4WhcNMzYxMTI1MDMzMTQ4WjARMQ8wDQYDVQQDDAZyZXRhaWwwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDBvnYq50kE9ASmIBchDU203VwEXnkkENDNQw4on2jRrwTn1kUn+K1rS5JTg7bwk14dHxjFKX+T3OyNt+evFll/hRJSs7lO6eswWyb11j+TqkG9q9AJZop0/Gdzt0qZ2KzPxlpEOyGdp2JkSaTRoak/IBGBIPzQysgmfrcc/8fe/f/Vwz3DNPkLJhmq5NTgoYUa8nxNoOfLage8RVv3H7AEi+bK2D9AqkAHGajAnIgdmCIciVwhM2fuUm2Y437Lpi+5B/hXQB8m/sil8//Z0sRJsswtbWs1bRbjWzZiGxUQEOSXIw7t/vN/MRGoM9N9fJh1LD7Dd90vzT1oEsNdXdL9AgMBAAEwDQYJKoZIhvcNAQELBQADggEBAA4Kq7Z/hDP/NXgR+ZPEYjGOG3IEpNU38eB6Mo+8a0m+FhaGFZc4xRw4HTAMzbWXG6P1zrnh5+Bs9jdmFiMpsMPbYi25YrveD7ZdmZPtAg384sRW0NxrVt+OKHw/Te06F5s8OrKl9dCMnCBlWixN+0RWMhmWAFkZGCrEaZfB4vpwkLe48l22Gp+l159bo4vsdfZTvRVy8skGneJdbt+egykjQ4yZPixofmWTFSFgCY7gIWHCSOepkTMz4EVt6w46Fjg1+eP8mUcEIXmPNtmj8yp+L+A9WioYR18XrehpO9lhP4M/psz0pS3z/OkwGcsxGoxSSAvkm1QOeop7tOv6L/E=
4aef3cf6-56a4-46ab-a98c-2dc39aef6e9e	cc207cf8-2b97-4927-bb74-0f1b0fc83d14	priority	100
1981185d-790e-48af-99c7-9e1db283156e	cc207cf8-2b97-4927-bb74-0f1b0fc83d14	keyUse	ENC
5a313dd6-5833-493d-a37b-9e7bdc05128d	bdd4850c-06d5-4e89-926a-dd51d403e5be	kc.user.profile.config	{"attributes":[{"name":"username","displayName":"${username}","validations":{"length":{"min":3,"max":255},"username-prohibited-characters":{},"up-username-not-idn-homograph":{}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"email","displayName":"${email}","validations":{"email":{},"length":{"max":255}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"firstName","displayName":"${firstName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"lastName","displayName":"${lastName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false}],"groups":[{"name":"user-metadata","displayHeader":"User metadata","displayDescription":"Attributes, which refer to user metadata"}],"unmanagedAttributePolicy":"ENABLED"}
c76739d3-1e3f-4c52-a35a-389dd8a0159c	bb6c03ed-5fe6-49ee-ab1a-daa3a4e563fc	algorithm	HS512
b9f2e923-8df6-49f8-951b-afd96505257b	bb6c03ed-5fe6-49ee-ab1a-daa3a4e563fc	priority	100
a5010417-80a3-4206-89e0-04eae1f16b80	cc207cf8-2b97-4927-bb74-0f1b0fc83d14	privateKey	MIIEpAIBAAKCAQEAt4lJFmBLcf0iJ7pX9olJ9ZmWympsevGQKzfxsyE4W5wF/VF8Jw9kPc/cvH3X9ofrZ2rWm6ehyXLsqwaD44qkoQFrYvRql3RptjMHxtYNZkqlep+rklIJTjzJVzFy1AkNuu4UqSR8VITdW/4YEF1e13FCv4FsaR7koDn5g52P4kLh0NHZoBZYDaEe8/bktjp8vov8qSxnixALs+cY1PbQNJ4mrGDyP8caELz+rSOeVcaQ1tg100Oaq0VjsB7tUihfwdTqn+PFzhxD/AUNhL61j9ZZdYSMlX+pcqyncf82GQKP4zlmr7qzCs/TuCQRCQI/n59//I09KxJgtGzYU2VX+QIDAQABAoIBAD2lAsNdPHngx6QIVpsbqZewKpF6BU2V7RJXC/taYQ+D7A8VW1nTNZv9QOqeafcH1+04WTSWrSR4UT1wRsQaQQlC7MqjxVlxZEAqC6ahJocA82uoTXwryaxZhlae6S6Gi/IJHS9ibdAFgEPxqCt28O/zvrOLyNnV4nxefIvUVAtuUXpv2m9J4FuFkeCb0WNE7hWj+L9OtD/EWkdfguxI16RVK9PQRLuZ6cHWG7NbvwbwcQAUJQfkGwQDQbO2VRsujXLAkLsYt17GVOrvqKJgYJbTm22OPjstXzDg0HAHHR+Ro+jwl0Ha1QrEoMwN+KUPl/1+OYwG2esoFZa0+koiHDECgYEA5wdkXKYfLpZ7xrISy8nQQzk9Y+RfiNML+GTTcbdAksmauV1Jp3492+qOqqupEAykNpsSXKBdQl6Js+THXnwqUS2uwb/BBprwuHeW3xjFtL45rdAMb/gbbVQ889LaHsF8uZCfSDPHhkjyFZcLmPrT2SXpuBI7moTPZSusSXKmUWcCgYEAy1/D3ae24BZExqu0WDOQTxN+t5606tTxxOz92s1f2lz0chbM8lKl4iKlomADk4LfLZ1b0PbgK6ObMhvqFjEVK4uos3Z4x8P3odULAWnGQwawalGS9NLZBOt/LXKtSeDFe5QYsqswpAQjS5bCWid8Qz9BTkkfRyrp40+wT572T58CgYEA4xkrGL/biwo15d2KCHT7mfkcVaNaHb+H1sYV64R9n006INiI3HKGEDWDxFU1vScQDPVmmVKyGdmgdwt+x2w6lM3ZKW97KSkJU+uKjQdm4QLU4/zNHQvAujnCKNOtwenk1uxJBsqPaXsvLPXrWpfFw4E3O9AAcyX2ULcbhp+CyiUCgYEAqmvXb/jIsEM44tqjx31+IiWN/ETMCjTjXEfT+fQ7rHpUhP5CQ5WqWDL8ZXLbzFLQviKs/BDEjQ0OUhE+OdZrjQ/9EFXopE29RymFjWubrjL+xjkRUoMVRKAq9GSyfcQS+JmDkMUPf4HQKdlth6qq4JczHGz9/t8hG1B9yFrGwLUCgYArO30svRUMkkVsF4iap1eOOvFjTTUerX4GP+EBIzfPplair8WnunL43PKB1Ze7uSwOtGlJ0xrygo+ykpZPu6EG+gnlgpiHN1ZErmpUsmITqBZC90k9raKrBmPco4rfqWcO5qRF5xSNBvJvvyjszwshxNHul/nAAuiG49TbBuzr/g==
f0fa9a0e-3e8d-419b-90d5-0fe838188e4c	cc207cf8-2b97-4927-bb74-0f1b0fc83d14	certificate	MIICmzCCAYMCBgGiEMJzEzANBgkqhkiG9w0BAQsFADARMQ8wDQYDVQQDDAZyZXRhaWwwHhcNMjYxMTI1MDMzMDA4WhcNMzYxMTI1MDMzMTQ4WjARMQ8wDQYDVQQDDAZyZXRhaWwwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQC3iUkWYEtx/SInulf2iUn1mZbKamx68ZArN/GzIThbnAX9UXwnD2Q9z9y8fdf2h+tnatabp6HJcuyrBoPjiqShAWti9GqXdGm2MwfG1g1mSqV6n6uSUglOPMlXMXLUCQ267hSpJHxUhN1b/hgQXV7XcUK/gWxpHuSgOfmDnY/iQuHQ0dmgFlgNoR7z9uS2Ony+i/ypLGeLEAuz5xjU9tA0niasYPI/xxoQvP6tI55VxpDW2DXTQ5qrRWOwHu1SKF/B1Oqf48XOHEP8BQ2EvrWP1ll1hIyVf6lyrKdx/zYZAo/jOWavurMKz9O4JBEJAj+fn3/8jT0rEmC0bNhTZVf5AgMBAAEwDQYJKoZIhvcNAQELBQADggEBAHRm52q32AVVPPTmozIJMNtKVeOR9QYHkTux+hOfFMWu1Md7i7w+5Rxwr2krg8n/adqwXfUE1Usyx84p8F748KDjQJTmheNrXZ12J1RuOlS0WJb2HMhU4Guv5r1fdTmLp6/8v+zjZad0+tNyn/xwIAL6DyZ1vE+3qyxYWjf8EYCRK2xLJzhpgWVprCLEojFBWHTIQiZv/rGdEYKpJemjHUGw1Hte18s04At2K4I7sT1ytB5fv6DBSMI1N9KEn2jQNLZ4rsDaRH7+4hdI2l6LA0ZvzDstyMW4r5wVVUtak9OChzvsV9E+rPjcTsMeNbWRnFedi5ltf3uWFc9/JPVf3wY=
219acc39-ea63-4737-b00e-c4a35063ec1e	cc207cf8-2b97-4927-bb74-0f1b0fc83d14	algorithm	RSA-OAEP
455818d1-d9b1-46dd-9c78-799c0067c96a	e3286bf0-2651-4e90-93d0-94f1f2dc3bb2	secret	WHRx8oG2XYy3RLm2uf8yxw
ece9771d-ce41-462c-8ba0-f783364d80db	e3286bf0-2651-4e90-93d0-94f1f2dc3bb2	kid	b9c75f3d-3a54-48a3-a705-bd8d2525b315
e7506e9d-0c75-4a01-a5c1-bc7a994d0308	e3286bf0-2651-4e90-93d0-94f1f2dc3bb2	priority	100
4d4f090d-510d-44c8-9ef1-0671a019c9ac	52e8e5f2-def6-4dcd-b073-abe12ff06bed	max-clients	200
f66dad12-a90e-4771-93b4-8751c8212534	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	oidc-address-mapper
65c563da-700e-483c-b10d-8d0b2645d2c2	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	saml-role-list-mapper
f181b656-04d3-430b-8fb4-75e36ad76a0b	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	saml-user-attribute-mapper
14c81884-9bcf-4165-852b-aaa7d4582cf5	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
dd316ca4-e5f6-49e7-a1f5-886f8f4c1db3	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
5b82dedc-4998-4ca5-ba44-73e862de190b	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	oidc-full-name-mapper
95390a6d-f29e-4508-99af-cb22fa93fe3e	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
5a14dfd1-1c2f-46b6-a3f3-aaf2d6b981f4	87b938ac-1620-413b-8876-407c10af597f	allowed-protocol-mapper-types	saml-user-property-mapper
6c21c086-1d57-4c8c-ad0c-46d8f9ef7e56	85a36038-e8db-475d-85fc-e3674e17ebe6	client-uris-must-match	true
87eb42a1-854c-456f-9466-813b013a702e	85a36038-e8db-475d-85fc-e3674e17ebe6	host-sending-registration-request-must-match	true
23971820-bb7b-4a9e-8110-ebbad808be05	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	oidc-address-mapper
33ed3639-b255-461d-87f2-c3dcadef9593	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	oidc-sha256-pairwise-sub-mapper
10e54111-f1c3-431d-a50d-7e755aac865d	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	saml-user-property-mapper
21e68661-3819-416c-b577-f6717522a0b6	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	oidc-usermodel-property-mapper
e247f0f7-7b11-4f45-b808-782869cedebf	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	saml-role-list-mapper
b659940f-32f9-43fb-8d34-2c60019b13eb	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	saml-user-attribute-mapper
1245a4a6-b0e1-422d-b4fd-3adfccb853d0	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	oidc-usermodel-attribute-mapper
96072beb-d9d5-4404-a3cd-63af8b7467ab	de2b18e8-d868-49a5-8be1-ccdc8997cf54	allowed-protocol-mapper-types	oidc-full-name-mapper
2db1eb9e-e50a-4f50-a655-f7f3dd59f109	51043fda-3561-4b1e-b41a-903a52d3d395	allow-default-scopes	true
4dded6b9-5c10-481e-b624-7f603b51cda2	5267f57b-1866-4c26-8ae0-9fee37b77e8d	allow-default-scopes	true
c45f8e30-5c02-4384-a873-7872b2d9491a	11b41f88-d868-4d77-808c-cc1f1961b783	kc.user.profile.config	{"attributes":[{"name":"username","displayName":"${username}","validations":{"length":{"min":3,"max":255},"username-prohibited-characters":{},"up-username-not-idn-homograph":{}},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"email","displayName":"${email}","validations":{"email":{},"length":{"max":255}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"firstName","displayName":"${firstName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false},{"name":"lastName","displayName":"${lastName}","validations":{"length":{"max":255},"person-name-prohibited-characters":{}},"required":{"roles":["user"]},"permissions":{"view":["admin","user"],"edit":["admin","user"]},"multivalued":false}],"groups":[{"name":"user-metadata","displayHeader":"User metadata","displayDescription":"Attributes, which refer to user metadata"}],"unmanagedAttributePolicy":"ENABLED"}
deed7998-9854-4379-957e-85e8dc5c9c8b	cd60ee5d-1031-4586-a889-f60549e45711	priority	100
3f1c69e0-eb69-46f8-ade7-ec3ef9d2c6c6	cd60ee5d-1031-4586-a889-f60549e45711	algorithm	HS512
b29d4a37-1afc-4f6b-9032-94e338939483	bb6c03ed-5fe6-49ee-ab1a-daa3a4e563fc	kid	0f6164f1-ed0c-47ed-8a9c-d186933b077e
\.


--
-- Data for Name: composite_role; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.composite_role (composite, child_role) FROM stdin;
a003a2cf-cf0c-4048-8fbd-c418b7624249	758eb851-0560-4cae-a187-dcda2631cd25
a003a2cf-cf0c-4048-8fbd-c418b7624249	7bab3000-f39e-4deb-81ce-4ac794dc6762
a003a2cf-cf0c-4048-8fbd-c418b7624249	bc1bdd10-4427-49df-84ea-535f5917ad7d
a003a2cf-cf0c-4048-8fbd-c418b7624249	a0b2345d-e331-4a60-8d92-83a48a50edf4
a003a2cf-cf0c-4048-8fbd-c418b7624249	64a62cba-bc9a-4386-97d3-22be31f23f87
a003a2cf-cf0c-4048-8fbd-c418b7624249	a7bc2d50-c9af-457d-9a7c-e6730d671f9f
a003a2cf-cf0c-4048-8fbd-c418b7624249	312eedcb-0e0d-463d-a359-e6f73c735f47
a003a2cf-cf0c-4048-8fbd-c418b7624249	ece96341-0e56-4db2-8e78-4abc4951a054
a003a2cf-cf0c-4048-8fbd-c418b7624249	3b433bb1-df04-4ebf-af7b-e3c18a3dc5ed
a003a2cf-cf0c-4048-8fbd-c418b7624249	09f45bed-7906-4a81-9c5b-a4d0dfbc1ded
a003a2cf-cf0c-4048-8fbd-c418b7624249	64534a00-4e4f-484d-85ef-18e12ed05609
a003a2cf-cf0c-4048-8fbd-c418b7624249	74047f09-9b9d-42cb-a1b6-5a18e24b3529
a003a2cf-cf0c-4048-8fbd-c418b7624249	7cf2efd1-e2da-45ba-af76-db46ee3df440
a003a2cf-cf0c-4048-8fbd-c418b7624249	fcee795c-25b2-4b99-8cbf-ce41a94b034a
a003a2cf-cf0c-4048-8fbd-c418b7624249	8b0c0748-5ebb-4880-9c3d-53e6c5f5bf68
a003a2cf-cf0c-4048-8fbd-c418b7624249	b13f39e6-2abb-4faa-b1e2-ed5912daf4fc
a003a2cf-cf0c-4048-8fbd-c418b7624249	1df28bb7-6f81-4117-842c-68739b9df495
a003a2cf-cf0c-4048-8fbd-c418b7624249	e829730c-94e2-4108-a89a-a87a0c364353
64a62cba-bc9a-4386-97d3-22be31f23f87	b13f39e6-2abb-4faa-b1e2-ed5912daf4fc
a0b2345d-e331-4a60-8d92-83a48a50edf4	8b0c0748-5ebb-4880-9c3d-53e6c5f5bf68
a0b2345d-e331-4a60-8d92-83a48a50edf4	e829730c-94e2-4108-a89a-a87a0c364353
df83d39e-14ec-4561-8362-c24cbad0cfa8	4286ae3d-5ec3-44ac-a9e6-f09668564b0a
df83d39e-14ec-4561-8362-c24cbad0cfa8	8737aa03-1bc6-4a33-ae03-85f66c09444c
8737aa03-1bc6-4a33-ae03-85f66c09444c	eef0e7d0-e3cd-47db-94f0-93a801ae0f0e
79ef102b-a15b-4874-9d44-b47bd8663a92	f7b71fd8-1ec0-46c9-b26d-c1baf1335516
a003a2cf-cf0c-4048-8fbd-c418b7624249	3618a8b6-c445-4754-9c72-874c44477940
df83d39e-14ec-4561-8362-c24cbad0cfa8	111a41c3-8866-4169-9fec-12c0685921d2
df83d39e-14ec-4561-8362-c24cbad0cfa8	b7e5fcb6-d57a-448d-a3b3-e92762ddadff
a003a2cf-cf0c-4048-8fbd-c418b7624249	1d5d0084-1568-4729-ba67-0b7c16005d21
a003a2cf-cf0c-4048-8fbd-c418b7624249	843c4cc9-587e-4b78-a381-7c2d6d4de761
a003a2cf-cf0c-4048-8fbd-c418b7624249	bdd2aa61-4cc6-4fa5-8654-8d2047a11365
a003a2cf-cf0c-4048-8fbd-c418b7624249	112b285f-a02c-4041-9e25-f01222967200
a003a2cf-cf0c-4048-8fbd-c418b7624249	7efca981-a089-4bdf-a113-b9a1a5f41af1
a003a2cf-cf0c-4048-8fbd-c418b7624249	f30366f2-6611-4d69-8202-eff4debd6296
a003a2cf-cf0c-4048-8fbd-c418b7624249	9870b1e4-3bef-4604-96f4-e83db5b2749e
a003a2cf-cf0c-4048-8fbd-c418b7624249	8d939f1a-0524-46bd-b446-f1b7e78e4d72
a003a2cf-cf0c-4048-8fbd-c418b7624249	f8fe1b08-6127-4e36-b93c-9b990080b17a
a003a2cf-cf0c-4048-8fbd-c418b7624249	a28a431c-4bad-4c9c-804f-0bdfea596c2d
a003a2cf-cf0c-4048-8fbd-c418b7624249	89dc811b-4e96-4301-bc50-2b0d7d503cc2
a003a2cf-cf0c-4048-8fbd-c418b7624249	2eeaf3e1-85f3-42a5-9418-00e997844515
a003a2cf-cf0c-4048-8fbd-c418b7624249	c5811b4c-fa22-42a6-86c1-f40697947a43
a003a2cf-cf0c-4048-8fbd-c418b7624249	cd165409-9012-48fd-91ed-2ea3e743863d
a003a2cf-cf0c-4048-8fbd-c418b7624249	f1b40824-3b97-4247-9322-b0c1b3b88dca
a003a2cf-cf0c-4048-8fbd-c418b7624249	e9512213-5f7e-45fa-87f0-448e4bec1625
a003a2cf-cf0c-4048-8fbd-c418b7624249	fbe110af-b529-4e70-aa2e-4ded98351848
112b285f-a02c-4041-9e25-f01222967200	f1b40824-3b97-4247-9322-b0c1b3b88dca
bdd2aa61-4cc6-4fa5-8654-8d2047a11365	fbe110af-b529-4e70-aa2e-4ded98351848
bdd2aa61-4cc6-4fa5-8654-8d2047a11365	cd165409-9012-48fd-91ed-2ea3e743863d
d5934090-20f6-4f6b-962d-c4f48881d35b	1548bf5a-12fe-419a-baf0-f8553946f4ea
d5934090-20f6-4f6b-962d-c4f48881d35b	e776b6a6-a5bd-4e80-9c19-3687b4c6be7b
d5934090-20f6-4f6b-962d-c4f48881d35b	2796307c-607e-4b20-824b-81c646e07338
d5934090-20f6-4f6b-962d-c4f48881d35b	47372365-0b90-4400-8d49-d70c4d5fea28
d5934090-20f6-4f6b-962d-c4f48881d35b	4d558e08-25af-455f-a176-566952e1525d
d5934090-20f6-4f6b-962d-c4f48881d35b	80d1767e-64c8-469d-a7b5-b929ee084a1a
d5934090-20f6-4f6b-962d-c4f48881d35b	3c6052ba-ff66-4100-96ba-90e8737e43cd
d5934090-20f6-4f6b-962d-c4f48881d35b	ebc5b7b2-195b-44ed-9d25-604db2b5b67f
d5934090-20f6-4f6b-962d-c4f48881d35b	771a9ef2-e76c-436e-8ce3-82e8e5022ed0
d5934090-20f6-4f6b-962d-c4f48881d35b	183ea97a-c8dd-42ef-b50c-dca3651aa2e2
d5934090-20f6-4f6b-962d-c4f48881d35b	218c0eee-ed0e-440e-b1f6-624c24d9e924
d5934090-20f6-4f6b-962d-c4f48881d35b	1587cc9c-f038-42dd-852d-6d952d90be31
d5934090-20f6-4f6b-962d-c4f48881d35b	e26a6417-0506-4dcb-9f32-618cc1824975
d5934090-20f6-4f6b-962d-c4f48881d35b	07851ef0-3c50-4db2-85e0-6e76c23b5d6c
d5934090-20f6-4f6b-962d-c4f48881d35b	cc2834b6-0b0e-4f4f-bb8b-e29d849283b9
d5934090-20f6-4f6b-962d-c4f48881d35b	211245ad-bf5a-43d1-98d9-94cb89a9e894
d5934090-20f6-4f6b-962d-c4f48881d35b	7cb9d48b-1cb5-468a-8539-7ca679658093
2796307c-607e-4b20-824b-81c646e07338	07851ef0-3c50-4db2-85e0-6e76c23b5d6c
2796307c-607e-4b20-824b-81c646e07338	7cb9d48b-1cb5-468a-8539-7ca679658093
47372365-0b90-4400-8d49-d70c4d5fea28	cc2834b6-0b0e-4f4f-bb8b-e29d849283b9
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	e957aa77-2535-4261-9117-3e007429f9e7
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	80680193-a722-4e8f-b978-d296cdbd9142
80680193-a722-4e8f-b978-d296cdbd9142	9948d5ff-f0dd-4c73-9df7-13e550546c41
1eb15d28-982b-4fe4-b632-5f3ddcbc6471	a1b87237-f870-4186-90e0-bb99cb90f9fa
a003a2cf-cf0c-4048-8fbd-c418b7624249	616d85de-6ebb-45c0-a323-527f4c32eb70
d5934090-20f6-4f6b-962d-c4f48881d35b	eb33d5a6-91e7-4832-9804-c01b8fcd7e4e
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	abd709c0-08e2-4f7a-85b6-66a4eb3acfbb
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	3b8adeb7-d4a0-4bec-82a0-372a20023354
\.


--
-- Data for Name: credential; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.credential (id, salt, type, user_id, created_date, user_label, secret_data, credential_data, priority) FROM stdin;
3abeeb89-9474-43f5-aebc-998345cc3d68	\N	password	8c18878f-013e-44ea-bc3f-ecd85b956667	1795577237996	\N	{"value":"OD62ityC8k2htcBAqOLcn3V9+EBJgs95CuBlZ69oLPE=","salt":"4ATuhrRoyUrRcBYUMjZ8gg==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
e5592bfb-b0af-4916-86ad-6a69ba8daba6	\N	password	52fbe68c-f12a-4f57-9c81-809ffe31be3b	1795629749188	My password	{"value":"dYyUsEJPoPTeFuBKVbwuojMzYkJoek1fUJ2JuaRxlGs=","salt":"pXAIuScQ3N9ymw3TYI/KzA==","additionalParameters":{}}	{"hashIterations":5,"algorithm":"argon2","additionalParameters":{"hashLength":["32"],"memory":["7168"],"type":["id"],"version":["1.3"],"parallelism":["1"]}}	10
\.


--
-- Data for Name: databasechangelog; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.databasechangelog (id, author, filename, dateexecuted, orderexecuted, exectype, md5sum, description, comments, tag, liquibase, contexts, labels, deployment_id) FROM stdin;
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/jpa-changelog-1.0.0.Final.xml	2026-11-25 03:27:05.393744	1	EXECUTED	9:6f1016664e21e16d26517a4418f5e3df	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.23.2	\N	\N	5577223747
1.0.0.Final-KEYCLOAK-5461	sthorger@redhat.com	META-INF/db2-jpa-changelog-1.0.0.Final.xml	2026-11-25 03:27:05.472077	2	MARK_RAN	9:828775b1596a07d1200ba1d49e5e3941	createTable tableName=APPLICATION_DEFAULT_ROLES; createTable tableName=CLIENT; createTable tableName=CLIENT_SESSION; createTable tableName=CLIENT_SESSION_ROLE; createTable tableName=COMPOSITE_ROLE; createTable tableName=CREDENTIAL; createTable tab...		\N	4.23.2	\N	\N	5577223747
1.1.0.Beta1	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Beta1.xml	2026-11-25 03:27:05.559169	3	EXECUTED	9:5f090e44a7d595883c1fb61f4b41fd38	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=CLIENT_ATTRIBUTES; createTable tableName=CLIENT_SESSION_NOTE; createTable tableName=APP_NODE_REGISTRATIONS; addColumn table...		\N	4.23.2	\N	\N	5577223747
1.1.0.Final	sthorger@redhat.com	META-INF/jpa-changelog-1.1.0.Final.xml	2026-11-25 03:27:05.569401	4	EXECUTED	9:c07e577387a3d2c04d1adc9aaad8730e	renameColumn newColumnName=EVENT_TIME, oldColumnName=TIME, tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	5577223747
1.2.0.Beta1	psilva@redhat.com	META-INF/jpa-changelog-1.2.0.Beta1.xml	2026-11-25 03:27:05.803362	5	EXECUTED	9:b68ce996c655922dbcd2fe6b6ae72686	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.23.2	\N	\N	5577223747
1.2.0.Beta1	psilva@redhat.com	META-INF/db2-jpa-changelog-1.2.0.Beta1.xml	2026-11-25 03:27:05.855065	6	MARK_RAN	9:543b5c9989f024fe35c6f6c5a97de88e	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION; createTable tableName=PROTOCOL_MAPPER; createTable tableName=PROTOCOL_MAPPER_CONFIG; createTable tableName=...		\N	4.23.2	\N	\N	5577223747
1.2.0.RC1	bburke@redhat.com	META-INF/jpa-changelog-1.2.0.CR1.xml	2026-11-25 03:27:06.061604	7	EXECUTED	9:765afebbe21cf5bbca048e632df38336	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.23.2	\N	\N	5577223747
1.2.0.RC1	bburke@redhat.com	META-INF/db2-jpa-changelog-1.2.0.CR1.xml	2026-11-25 03:27:06.094909	8	MARK_RAN	9:db4a145ba11a6fdaefb397f6dbf829a1	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=MIGRATION_MODEL; createTable tableName=IDENTITY_P...		\N	4.23.2	\N	\N	5577223747
1.2.0.Final	keycloak	META-INF/jpa-changelog-1.2.0.Final.xml	2026-11-25 03:27:06.113526	9	EXECUTED	9:9d05c7be10cdb873f8bcb41bc3a8ab23	update tableName=CLIENT; update tableName=CLIENT; update tableName=CLIENT		\N	4.23.2	\N	\N	5577223747
1.3.0	bburke@redhat.com	META-INF/jpa-changelog-1.3.0.xml	2026-11-25 03:27:06.319145	10	EXECUTED	9:18593702353128d53111f9b1ff0b82b8	delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete tableName=USER_SESSION; createTable tableName=ADMI...		\N	4.23.2	\N	\N	5577223747
1.4.0	bburke@redhat.com	META-INF/jpa-changelog-1.4.0.xml	2026-11-25 03:27:06.427964	11	EXECUTED	9:6122efe5f090e41a85c0f1c9e52cbb62	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	5577223747
1.4.0	bburke@redhat.com	META-INF/db2-jpa-changelog-1.4.0.xml	2026-11-25 03:27:06.451464	12	MARK_RAN	9:e1ff28bf7568451453f844c5d54bb0b5	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	5577223747
1.5.0	bburke@redhat.com	META-INF/jpa-changelog-1.5.0.xml	2026-11-25 03:27:06.492183	13	EXECUTED	9:7af32cd8957fbc069f796b61217483fd	delete tableName=CLIENT_SESSION_AUTH_STATUS; delete tableName=CLIENT_SESSION_ROLE; delete tableName=CLIENT_SESSION_PROT_MAPPER; delete tableName=CLIENT_SESSION_NOTE; delete tableName=CLIENT_SESSION; delete tableName=USER_SESSION_NOTE; delete table...		\N	4.23.2	\N	\N	5577223747
1.6.1_from15	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-11-25 03:27:06.558195	14	EXECUTED	9:6005e15e84714cd83226bf7879f54190	addColumn tableName=REALM; addColumn tableName=KEYCLOAK_ROLE; addColumn tableName=CLIENT; createTable tableName=OFFLINE_USER_SESSION; createTable tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_US_SES_PK2, tableName=...		\N	4.23.2	\N	\N	5577223747
1.6.1_from16-pre	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-11-25 03:27:06.562268	15	MARK_RAN	9:bf656f5a2b055d07f314431cae76f06c	delete tableName=OFFLINE_CLIENT_SESSION; delete tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	5577223747
1.6.1_from16	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-11-25 03:27:06.569372	16	MARK_RAN	9:f8dadc9284440469dcf71e25ca6ab99b	dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_US_SES_PK, tableName=OFFLINE_USER_SESSION; dropPrimaryKey constraintName=CONSTRAINT_OFFLINE_CL_SES_PK, tableName=OFFLINE_CLIENT_SESSION; addColumn tableName=OFFLINE_USER_SESSION; update tableName=OF...		\N	4.23.2	\N	\N	5577223747
1.6.1	mposolda@redhat.com	META-INF/jpa-changelog-1.6.1.xml	2026-11-25 03:27:06.575491	17	EXECUTED	9:d41d8cd98f00b204e9800998ecf8427e	empty		\N	4.23.2	\N	\N	5577223747
1.7.0	bburke@redhat.com	META-INF/jpa-changelog-1.7.0.xml	2026-11-25 03:27:06.663888	18	EXECUTED	9:3368ff0be4c2855ee2dd9ca813b38d8e	createTable tableName=KEYCLOAK_GROUP; createTable tableName=GROUP_ROLE_MAPPING; createTable tableName=GROUP_ATTRIBUTE; createTable tableName=USER_GROUP_MEMBERSHIP; createTable tableName=REALM_DEFAULT_GROUPS; addColumn tableName=IDENTITY_PROVIDER; ...		\N	4.23.2	\N	\N	5577223747
1.8.0	mposolda@redhat.com	META-INF/jpa-changelog-1.8.0.xml	2026-11-25 03:27:06.772807	19	EXECUTED	9:8ac2fb5dd030b24c0570a763ed75ed20	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.23.2	\N	\N	5577223747
1.8.0-2	keycloak	META-INF/jpa-changelog-1.8.0.xml	2026-11-25 03:27:06.78188	20	EXECUTED	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.23.2	\N	\N	5577223747
1.8.0	mposolda@redhat.com	META-INF/db2-jpa-changelog-1.8.0.xml	2026-11-25 03:27:06.796357	21	MARK_RAN	9:831e82914316dc8a57dc09d755f23c51	addColumn tableName=IDENTITY_PROVIDER; createTable tableName=CLIENT_TEMPLATE; createTable tableName=CLIENT_TEMPLATE_ATTRIBUTES; createTable tableName=TEMPLATE_SCOPE_MAPPING; dropNotNullConstraint columnName=CLIENT_ID, tableName=PROTOCOL_MAPPER; ad...		\N	4.23.2	\N	\N	5577223747
1.8.0-2	keycloak	META-INF/db2-jpa-changelog-1.8.0.xml	2026-11-25 03:27:06.803523	22	MARK_RAN	9:f91ddca9b19743db60e3057679810e6c	dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; update tableName=CREDENTIAL		\N	4.23.2	\N	\N	5577223747
1.9.0	mposolda@redhat.com	META-INF/jpa-changelog-1.9.0.xml	2026-11-25 03:27:06.842833	23	EXECUTED	9:bc3d0f9e823a69dc21e23e94c7a94bb1	update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=REALM; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=REALM; update tableName=REALM; customChange; dr...		\N	4.23.2	\N	\N	5577223747
1.9.1	keycloak	META-INF/jpa-changelog-1.9.1.xml	2026-11-25 03:27:06.855979	24	EXECUTED	9:c9999da42f543575ab790e76439a2679	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=PUBLIC_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.23.2	\N	\N	5577223747
1.9.1	keycloak	META-INF/db2-jpa-changelog-1.9.1.xml	2026-11-25 03:27:06.862906	25	MARK_RAN	9:0d6c65c6f58732d81569e77b10ba301d	modifyDataType columnName=PRIVATE_KEY, tableName=REALM; modifyDataType columnName=CERTIFICATE, tableName=REALM		\N	4.23.2	\N	\N	5577223747
1.9.2	keycloak	META-INF/jpa-changelog-1.9.2.xml	2026-11-25 03:27:06.952514	26	EXECUTED	9:fc576660fc016ae53d2d4778d84d86d0	createIndex indexName=IDX_USER_EMAIL, tableName=USER_ENTITY; createIndex indexName=IDX_USER_ROLE_MAPPING, tableName=USER_ROLE_MAPPING; createIndex indexName=IDX_USER_GROUP_MAPPING, tableName=USER_GROUP_MEMBERSHIP; createIndex indexName=IDX_USER_CO...		\N	4.23.2	\N	\N	5577223747
authz-2.0.0	psilva@redhat.com	META-INF/jpa-changelog-authz-2.0.0.xml	2026-11-25 03:27:07.103909	27	EXECUTED	9:43ed6b0da89ff77206289e87eaa9c024	createTable tableName=RESOURCE_SERVER; addPrimaryKey constraintName=CONSTRAINT_FARS, tableName=RESOURCE_SERVER; addUniqueConstraint constraintName=UK_AU8TT6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER; createTable tableName=RESOURCE_SERVER_RESOU...		\N	4.23.2	\N	\N	5577223747
authz-2.5.1	psilva@redhat.com	META-INF/jpa-changelog-authz-2.5.1.xml	2026-11-25 03:27:07.115895	28	EXECUTED	9:44bae577f551b3738740281eceb4ea70	update tableName=RESOURCE_SERVER_POLICY		\N	4.23.2	\N	\N	5577223747
2.1.0-KEYCLOAK-5461	bburke@redhat.com	META-INF/jpa-changelog-2.1.0.xml	2026-11-25 03:27:07.255056	29	EXECUTED	9:bd88e1f833df0420b01e114533aee5e8	createTable tableName=BROKER_LINK; createTable tableName=FED_USER_ATTRIBUTE; createTable tableName=FED_USER_CONSENT; createTable tableName=FED_USER_CONSENT_ROLE; createTable tableName=FED_USER_CONSENT_PROT_MAPPER; createTable tableName=FED_USER_CR...		\N	4.23.2	\N	\N	5577223747
2.2.0	bburke@redhat.com	META-INF/jpa-changelog-2.2.0.xml	2026-11-25 03:27:07.286866	30	EXECUTED	9:a7022af5267f019d020edfe316ef4371	addColumn tableName=ADMIN_EVENT_ENTITY; createTable tableName=CREDENTIAL_ATTRIBUTE; createTable tableName=FED_CREDENTIAL_ATTRIBUTE; modifyDataType columnName=VALUE, tableName=CREDENTIAL; addForeignKeyConstraint baseTableName=FED_CREDENTIAL_ATTRIBU...		\N	4.23.2	\N	\N	5577223747
2.3.0	bburke@redhat.com	META-INF/jpa-changelog-2.3.0.xml	2026-11-25 03:27:07.32528	31	EXECUTED	9:fc155c394040654d6a79227e56f5e25a	createTable tableName=FEDERATED_USER; addPrimaryKey constraintName=CONSTR_FEDERATED_USER, tableName=FEDERATED_USER; dropDefaultValue columnName=TOTP, tableName=USER_ENTITY; dropColumn columnName=TOTP, tableName=USER_ENTITY; addColumn tableName=IDE...		\N	4.23.2	\N	\N	5577223747
2.4.0	bburke@redhat.com	META-INF/jpa-changelog-2.4.0.xml	2026-11-25 03:27:07.334839	32	EXECUTED	9:eac4ffb2a14795e5dc7b426063e54d88	customChange		\N	4.23.2	\N	\N	5577223747
2.5.0	bburke@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-11-25 03:27:07.34628	33	EXECUTED	9:54937c05672568c4c64fc9524c1e9462	customChange; modifyDataType columnName=USER_ID, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	5577223747
2.5.0-unicode-oracle	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-11-25 03:27:07.354414	34	MARK_RAN	9:3a32bace77c84d7678d035a7f5a8084e	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.23.2	\N	\N	5577223747
2.5.0-unicode-other-dbs	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-11-25 03:27:07.430757	35	EXECUTED	9:33d72168746f81f98ae3a1e8e0ca3554	modifyDataType columnName=DESCRIPTION, tableName=AUTHENTICATION_FLOW; modifyDataType columnName=DESCRIPTION, tableName=CLIENT_TEMPLATE; modifyDataType columnName=DESCRIPTION, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=DESCRIPTION,...		\N	4.23.2	\N	\N	5577223747
2.5.0-duplicate-email-support	slawomir@dabek.name	META-INF/jpa-changelog-2.5.0.xml	2026-11-25 03:27:07.441374	36	EXECUTED	9:61b6d3d7a4c0e0024b0c839da283da0c	addColumn tableName=REALM		\N	4.23.2	\N	\N	5577223747
2.5.0-unique-group-names	hmlnarik@redhat.com	META-INF/jpa-changelog-2.5.0.xml	2026-11-25 03:27:07.454712	37	EXECUTED	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	5577223747
2.5.1	bburke@redhat.com	META-INF/jpa-changelog-2.5.1.xml	2026-11-25 03:27:07.462384	38	EXECUTED	9:a2b870802540cb3faa72098db5388af3	addColumn tableName=FED_USER_CONSENT		\N	4.23.2	\N	\N	5577223747
3.0.0	bburke@redhat.com	META-INF/jpa-changelog-3.0.0.xml	2026-11-25 03:27:07.471632	39	EXECUTED	9:132a67499ba24bcc54fb5cbdcfe7e4c0	addColumn tableName=IDENTITY_PROVIDER		\N	4.23.2	\N	\N	5577223747
3.2.0-fix	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-11-25 03:27:07.476017	40	MARK_RAN	9:938f894c032f5430f2b0fafb1a243462	addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS		\N	4.23.2	\N	\N	5577223747
3.2.0-fix-with-keycloak-5416	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-11-25 03:27:07.483299	41	MARK_RAN	9:845c332ff1874dc5d35974b0babf3006	dropIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS; addNotNullConstraint columnName=REALM_ID, tableName=CLIENT_INITIAL_ACCESS; createIndex indexName=IDX_CLIENT_INIT_ACC_REALM, tableName=CLIENT_INITIAL_ACCESS		\N	4.23.2	\N	\N	5577223747
3.2.0-fix-offline-sessions	hmlnarik	META-INF/jpa-changelog-3.2.0.xml	2026-11-25 03:27:07.492541	42	EXECUTED	9:fc86359c079781adc577c5a217e4d04c	customChange		\N	4.23.2	\N	\N	5577223747
3.2.0-fixed	keycloak	META-INF/jpa-changelog-3.2.0.xml	2026-11-25 03:27:07.818741	43	EXECUTED	9:59a64800e3c0d09b825f8a3b444fa8f4	addColumn tableName=REALM; dropPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_PK2, tableName=OFFLINE_CLIENT_SESSION; dropColumn columnName=CLIENT_SESSION_ID, tableName=OFFLINE_CLIENT_SESSION; addPrimaryKey constraintName=CONSTRAINT_OFFL_CL_SES_P...		\N	4.23.2	\N	\N	5577223747
3.3.0	keycloak	META-INF/jpa-changelog-3.3.0.xml	2026-11-25 03:27:07.832866	44	EXECUTED	9:d48d6da5c6ccf667807f633fe489ce88	addColumn tableName=USER_ENTITY		\N	4.23.2	\N	\N	5577223747
authz-3.4.0.CR1-resource-server-pk-change-part1	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-11-25 03:27:07.846498	45	EXECUTED	9:dde36f7973e80d71fceee683bc5d2951	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_RESOURCE; addColumn tableName=RESOURCE_SERVER_SCOPE		\N	4.23.2	\N	\N	5577223747
authz-3.4.0.CR1-resource-server-pk-change-part2-KEYCLOAK-6095	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-11-25 03:27:07.857844	46	EXECUTED	9:b855e9b0a406b34fa323235a0cf4f640	customChange		\N	4.23.2	\N	\N	5577223747
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-11-25 03:27:07.864307	47	MARK_RAN	9:51abbacd7b416c50c4421a8cabf7927e	dropIndex indexName=IDX_RES_SERV_POL_RES_SERV, tableName=RESOURCE_SERVER_POLICY; dropIndex indexName=IDX_RES_SRV_RES_RES_SRV, tableName=RESOURCE_SERVER_RESOURCE; dropIndex indexName=IDX_RES_SRV_SCOPE_RES_SRV, tableName=RESOURCE_SERVER_SCOPE		\N	4.23.2	\N	\N	5577223747
authz-3.4.0.CR1-resource-server-pk-change-part3-fixed-nodropindex	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-11-25 03:27:08.003363	48	EXECUTED	9:bdc99e567b3398bac83263d375aad143	addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_POLICY; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, tableName=RESOURCE_SERVER_RESOURCE; addNotNullConstraint columnName=RESOURCE_SERVER_CLIENT_ID, ...		\N	4.23.2	\N	\N	5577223747
authn-3.4.0.CR1-refresh-token-max-reuse	glavoie@gmail.com	META-INF/jpa-changelog-authz-3.4.0.CR1.xml	2026-11-25 03:27:08.018579	49	EXECUTED	9:d198654156881c46bfba39abd7769e69	addColumn tableName=REALM		\N	4.23.2	\N	\N	5577223747
3.4.0	keycloak	META-INF/jpa-changelog-3.4.0.xml	2026-11-25 03:27:08.135473	50	EXECUTED	9:cfdd8736332ccdd72c5256ccb42335db	addPrimaryKey constraintName=CONSTRAINT_REALM_DEFAULT_ROLES, tableName=REALM_DEFAULT_ROLES; addPrimaryKey constraintName=CONSTRAINT_COMPOSITE_ROLE, tableName=COMPOSITE_ROLE; addPrimaryKey constraintName=CONSTR_REALM_DEFAULT_GROUPS, tableName=REALM...		\N	4.23.2	\N	\N	5577223747
3.4.0-KEYCLOAK-5230	hmlnarik@redhat.com	META-INF/jpa-changelog-3.4.0.xml	2026-11-25 03:27:08.219991	51	EXECUTED	9:7c84de3d9bd84d7f077607c1a4dcb714	createIndex indexName=IDX_FU_ATTRIBUTE, tableName=FED_USER_ATTRIBUTE; createIndex indexName=IDX_FU_CONSENT, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CONSENT_RU, tableName=FED_USER_CONSENT; createIndex indexName=IDX_FU_CREDENTIAL, t...		\N	4.23.2	\N	\N	5577223747
3.4.1	psilva@redhat.com	META-INF/jpa-changelog-3.4.1.xml	2026-11-25 03:27:08.228628	52	EXECUTED	9:5a6bb36cbefb6a9d6928452c0852af2d	modifyDataType columnName=VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
3.4.2	keycloak	META-INF/jpa-changelog-3.4.2.xml	2026-11-25 03:27:08.23582	53	EXECUTED	9:8f23e334dbc59f82e0a328373ca6ced0	update tableName=REALM		\N	4.23.2	\N	\N	5577223747
3.4.2-KEYCLOAK-5172	mkanis@redhat.com	META-INF/jpa-changelog-3.4.2.xml	2026-11-25 03:27:08.244714	54	EXECUTED	9:9156214268f09d970cdf0e1564d866af	update tableName=CLIENT		\N	4.23.2	\N	\N	5577223747
4.0.0-KEYCLOAK-6335	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-11-25 03:27:08.260111	55	EXECUTED	9:db806613b1ed154826c02610b7dbdf74	createTable tableName=CLIENT_AUTH_FLOW_BINDINGS; addPrimaryKey constraintName=C_CLI_FLOW_BIND, tableName=CLIENT_AUTH_FLOW_BINDINGS		\N	4.23.2	\N	\N	5577223747
4.0.0-CLEANUP-UNUSED-TABLE	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-11-25 03:27:08.26905	56	EXECUTED	9:229a041fb72d5beac76bb94a5fa709de	dropTable tableName=CLIENT_IDENTITY_PROV_MAPPING		\N	4.23.2	\N	\N	5577223747
4.0.0-KEYCLOAK-6228	bburke@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-11-25 03:27:08.314199	57	EXECUTED	9:079899dade9c1e683f26b2aa9ca6ff04	dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; dropNotNullConstraint columnName=CLIENT_ID, tableName=USER_CONSENT; addColumn tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHO...		\N	4.23.2	\N	\N	5577223747
4.0.0-KEYCLOAK-5579-fixed	mposolda@redhat.com	META-INF/jpa-changelog-4.0.0.xml	2026-11-25 03:27:08.677997	58	EXECUTED	9:139b79bcbbfe903bb1c2d2a4dbf001d9	dropForeignKeyConstraint baseTableName=CLIENT_TEMPLATE_ATTRIBUTES, constraintName=FK_CL_TEMPL_ATTR_TEMPL; renameTable newTableName=CLIENT_SCOPE_ATTRIBUTES, oldTableName=CLIENT_TEMPLATE_ATTRIBUTES; renameColumn newColumnName=SCOPE_ID, oldColumnName...		\N	4.23.2	\N	\N	5577223747
authz-4.0.0.CR1	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.CR1.xml	2026-11-25 03:27:08.753343	59	EXECUTED	9:b55738ad889860c625ba2bf483495a04	createTable tableName=RESOURCE_SERVER_PERM_TICKET; addPrimaryKey constraintName=CONSTRAINT_FAPMT, tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRHO213XCX4WNKOG82SSPMT...		\N	4.23.2	\N	\N	5577223747
authz-4.0.0.Beta3	psilva@redhat.com	META-INF/jpa-changelog-authz-4.0.0.Beta3.xml	2026-11-25 03:27:08.767798	60	EXECUTED	9:e0057eac39aa8fc8e09ac6cfa4ae15fe	addColumn tableName=RESOURCE_SERVER_POLICY; addColumn tableName=RESOURCE_SERVER_PERM_TICKET; addForeignKeyConstraint baseTableName=RESOURCE_SERVER_PERM_TICKET, constraintName=FK_FRSRPO2128CX4WNKOG82SSRFY, referencedTableName=RESOURCE_SERVER_POLICY		\N	4.23.2	\N	\N	5577223747
authz-4.2.0.Final	mhajas@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2026-11-25 03:27:08.782707	61	EXECUTED	9:42a33806f3a0443fe0e7feeec821326c	createTable tableName=RESOURCE_URIS; addForeignKeyConstraint baseTableName=RESOURCE_URIS, constraintName=FK_RESOURCE_SERVER_URIS, referencedTableName=RESOURCE_SERVER_RESOURCE; customChange; dropColumn columnName=URI, tableName=RESOURCE_SERVER_RESO...		\N	4.23.2	\N	\N	5577223747
authz-4.2.0.Final-KEYCLOAK-9944	hmlnarik@redhat.com	META-INF/jpa-changelog-authz-4.2.0.Final.xml	2026-11-25 03:27:08.7943	62	EXECUTED	9:9968206fca46eecc1f51db9c024bfe56	addPrimaryKey constraintName=CONSTRAINT_RESOUR_URIS_PK, tableName=RESOURCE_URIS		\N	4.23.2	\N	\N	5577223747
4.2.0-KEYCLOAK-6313	wadahiro@gmail.com	META-INF/jpa-changelog-4.2.0.xml	2026-11-25 03:27:08.80171	63	EXECUTED	9:92143a6daea0a3f3b8f598c97ce55c3d	addColumn tableName=REQUIRED_ACTION_PROVIDER		\N	4.23.2	\N	\N	5577223747
4.3.0-KEYCLOAK-7984	wadahiro@gmail.com	META-INF/jpa-changelog-4.3.0.xml	2026-11-25 03:27:08.807612	64	EXECUTED	9:82bab26a27195d889fb0429003b18f40	update tableName=REQUIRED_ACTION_PROVIDER		\N	4.23.2	\N	\N	5577223747
4.6.0-KEYCLOAK-7950	psilva@redhat.com	META-INF/jpa-changelog-4.6.0.xml	2026-11-25 03:27:08.81449	65	EXECUTED	9:e590c88ddc0b38b0ae4249bbfcb5abc3	update tableName=RESOURCE_SERVER_RESOURCE		\N	4.23.2	\N	\N	5577223747
4.6.0-KEYCLOAK-8377	keycloak	META-INF/jpa-changelog-4.6.0.xml	2026-11-25 03:27:08.845224	66	EXECUTED	9:5c1f475536118dbdc38d5d7977950cc0	createTable tableName=ROLE_ATTRIBUTE; addPrimaryKey constraintName=CONSTRAINT_ROLE_ATTRIBUTE_PK, tableName=ROLE_ATTRIBUTE; addForeignKeyConstraint baseTableName=ROLE_ATTRIBUTE, constraintName=FK_ROLE_ATTRIBUTE_ID, referencedTableName=KEYCLOAK_ROLE...		\N	4.23.2	\N	\N	5577223747
4.6.0-KEYCLOAK-8555	gideonray@gmail.com	META-INF/jpa-changelog-4.6.0.xml	2026-11-25 03:27:08.858495	67	EXECUTED	9:e7c9f5f9c4d67ccbbcc215440c718a17	createIndex indexName=IDX_COMPONENT_PROVIDER_TYPE, tableName=COMPONENT		\N	4.23.2	\N	\N	5577223747
4.7.0-KEYCLOAK-1267	sguilhen@redhat.com	META-INF/jpa-changelog-4.7.0.xml	2026-11-25 03:27:08.866512	68	EXECUTED	9:88e0bfdda924690d6f4e430c53447dd5	addColumn tableName=REALM		\N	4.23.2	\N	\N	5577223747
4.7.0-KEYCLOAK-7275	keycloak	META-INF/jpa-changelog-4.7.0.xml	2026-11-25 03:27:08.892853	69	EXECUTED	9:f53177f137e1c46b6a88c59ec1cb5218	renameColumn newColumnName=CREATED_ON, oldColumnName=LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION; addNotNullConstraint columnName=CREATED_ON, tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_USER_SESSION; customChange; createIn...		\N	4.23.2	\N	\N	5577223747
4.8.0-KEYCLOAK-8835	sguilhen@redhat.com	META-INF/jpa-changelog-4.8.0.xml	2026-11-25 03:27:08.90738	70	EXECUTED	9:a74d33da4dc42a37ec27121580d1459f	addNotNullConstraint columnName=SSO_MAX_LIFESPAN_REMEMBER_ME, tableName=REALM; addNotNullConstraint columnName=SSO_IDLE_TIMEOUT_REMEMBER_ME, tableName=REALM		\N	4.23.2	\N	\N	5577223747
authz-7.0.0-KEYCLOAK-10443	psilva@redhat.com	META-INF/jpa-changelog-authz-7.0.0.xml	2026-11-25 03:27:08.919006	71	EXECUTED	9:fd4ade7b90c3b67fae0bfcfcb42dfb5f	addColumn tableName=RESOURCE_SERVER		\N	4.23.2	\N	\N	5577223747
8.0.0-adding-credential-columns	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-11-25 03:27:08.931927	72	EXECUTED	9:aa072ad090bbba210d8f18781b8cebf4	addColumn tableName=CREDENTIAL; addColumn tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	5577223747
8.0.0-updating-credential-data-not-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-11-25 03:27:08.94678	73	EXECUTED	9:1ae6be29bab7c2aa376f6983b932be37	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	5577223747
8.0.0-updating-credential-data-oracle-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-11-25 03:27:08.960536	74	MARK_RAN	9:14706f286953fc9a25286dbd8fb30d97	update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL; update tableName=FED_USER_CREDENTIAL		\N	4.23.2	\N	\N	5577223747
8.0.0-credential-cleanup-fixed	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-11-25 03:27:08.997648	75	EXECUTED	9:2b9cc12779be32c5b40e2e67711a218b	dropDefaultValue columnName=COUNTER, tableName=CREDENTIAL; dropDefaultValue columnName=DIGITS, tableName=CREDENTIAL; dropDefaultValue columnName=PERIOD, tableName=CREDENTIAL; dropDefaultValue columnName=ALGORITHM, tableName=CREDENTIAL; dropColumn ...		\N	4.23.2	\N	\N	5577223747
8.0.0-resource-tag-support	keycloak	META-INF/jpa-changelog-8.0.0.xml	2026-11-25 03:27:09.012798	76	EXECUTED	9:91fa186ce7a5af127a2d7a91ee083cc5	addColumn tableName=MIGRATION_MODEL; createIndex indexName=IDX_UPDATE_TIME, tableName=MIGRATION_MODEL		\N	4.23.2	\N	\N	5577223747
9.0.0-always-display-client	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-11-25 03:27:09.02185	77	EXECUTED	9:6335e5c94e83a2639ccd68dd24e2e5ad	addColumn tableName=CLIENT		\N	4.23.2	\N	\N	5577223747
9.0.0-drop-constraints-for-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-11-25 03:27:09.026147	78	MARK_RAN	9:6bdb5658951e028bfe16fa0a8228b530	dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5PMT, tableName=RESOURCE_SERVER_PERM_TICKET; dropUniqueConstraint constraintName=UK_FRSR6T700S9V50BU18WS5HA6, tableName=RESOURCE_SERVER_RESOURCE; dropPrimaryKey constraintName=CONSTRAINT_O...		\N	4.23.2	\N	\N	5577223747
9.0.0-increase-column-size-federated-fk	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-11-25 03:27:09.083545	79	EXECUTED	9:d5bc15a64117ccad481ce8792d4c608f	modifyDataType columnName=CLIENT_ID, tableName=FED_USER_CONSENT; modifyDataType columnName=CLIENT_REALM_CONSTRAINT, tableName=KEYCLOAK_ROLE; modifyDataType columnName=OWNER, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=CLIENT_ID, ta...		\N	4.23.2	\N	\N	5577223747
9.0.0-recreate-constraints-after-column-increase	keycloak	META-INF/jpa-changelog-9.0.0.xml	2026-11-25 03:27:09.089621	80	MARK_RAN	9:077cba51999515f4d3e7ad5619ab592c	addNotNullConstraint columnName=CLIENT_ID, tableName=OFFLINE_CLIENT_SESSION; addNotNullConstraint columnName=OWNER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNullConstraint columnName=REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; addNotNull...		\N	4.23.2	\N	\N	5577223747
9.0.1-add-index-to-client.client_id	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-11-25 03:27:09.104167	81	EXECUTED	9:be969f08a163bf47c6b9e9ead8ac2afb	createIndex indexName=IDX_CLIENT_ID, tableName=CLIENT		\N	4.23.2	\N	\N	5577223747
9.0.1-KEYCLOAK-12579-drop-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-11-25 03:27:09.107268	82	MARK_RAN	9:6d3bb4408ba5a72f39bd8a0b301ec6e3	dropUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	5577223747
9.0.1-KEYCLOAK-12579-add-not-null-constraint	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-11-25 03:27:09.116549	83	EXECUTED	9:966bda61e46bebf3cc39518fbed52fa7	addNotNullConstraint columnName=PARENT_GROUP, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	5577223747
9.0.1-KEYCLOAK-12579-recreate-constraints	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-11-25 03:27:09.120276	84	MARK_RAN	9:8dcac7bdf7378e7d823cdfddebf72fda	addUniqueConstraint constraintName=SIBLING_NAMES, tableName=KEYCLOAK_GROUP		\N	4.23.2	\N	\N	5577223747
9.0.1-add-index-to-events	keycloak	META-INF/jpa-changelog-9.0.1.xml	2026-11-25 03:27:09.132038	85	EXECUTED	9:7d93d602352a30c0c317e6a609b56599	createIndex indexName=IDX_EVENT_TIME, tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	5577223747
map-remove-ri	keycloak	META-INF/jpa-changelog-11.0.0.xml	2026-11-25 03:27:09.141285	86	EXECUTED	9:71c5969e6cdd8d7b6f47cebc86d37627	dropForeignKeyConstraint baseTableName=REALM, constraintName=FK_TRAF444KK6QRKMS7N56AIWQ5Y; dropForeignKeyConstraint baseTableName=KEYCLOAK_ROLE, constraintName=FK_KJHO5LE2C0RAL09FL8CM9WFW9		\N	4.23.2	\N	\N	5577223747
map-remove-ri	keycloak	META-INF/jpa-changelog-12.0.0.xml	2026-11-25 03:27:09.15428	87	EXECUTED	9:a9ba7d47f065f041b7da856a81762021	dropForeignKeyConstraint baseTableName=REALM_DEFAULT_GROUPS, constraintName=FK_DEF_GROUPS_GROUP; dropForeignKeyConstraint baseTableName=REALM_DEFAULT_ROLES, constraintName=FK_H4WPD7W4HSOOLNI3H0SW7BTJE; dropForeignKeyConstraint baseTableName=CLIENT...		\N	4.23.2	\N	\N	5577223747
12.1.0-add-realm-localization-table	keycloak	META-INF/jpa-changelog-12.0.0.xml	2026-11-25 03:27:09.177179	88	EXECUTED	9:fffabce2bc01e1a8f5110d5278500065	createTable tableName=REALM_LOCALIZATIONS; addPrimaryKey tableName=REALM_LOCALIZATIONS		\N	4.23.2	\N	\N	5577223747
default-roles	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.187162	89	EXECUTED	9:fa8a5b5445e3857f4b010bafb5009957	addColumn tableName=REALM; customChange		\N	4.23.2	\N	\N	5577223747
default-roles-cleanup	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.197551	90	EXECUTED	9:67ac3241df9a8582d591c5ed87125f39	dropTable tableName=REALM_DEFAULT_ROLES; dropTable tableName=CLIENT_DEFAULT_ROLES		\N	4.23.2	\N	\N	5577223747
13.0.0-KEYCLOAK-16844	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.210419	91	EXECUTED	9:ad1194d66c937e3ffc82386c050ba089	createIndex indexName=IDX_OFFLINE_USS_PRELOAD, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	5577223747
map-remove-ri-13.0.0	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.222861	92	EXECUTED	9:d9be619d94af5a2f5d07b9f003543b91	dropForeignKeyConstraint baseTableName=DEFAULT_CLIENT_SCOPE, constraintName=FK_R_DEF_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SCOPE_CLIENT, constraintName=FK_C_CLI_SCOPE_SCOPE; dropForeignKeyConstraint baseTableName=CLIENT_SC...		\N	4.23.2	\N	\N	5577223747
13.0.0-KEYCLOAK-17992-drop-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.226344	93	MARK_RAN	9:544d201116a0fcc5a5da0925fbbc3bde	dropPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CLSCOPE_CL, tableName=CLIENT_SCOPE_CLIENT; dropIndex indexName=IDX_CL_CLSCOPE, tableName=CLIENT_SCOPE_CLIENT		\N	4.23.2	\N	\N	5577223747
13.0.0-increase-column-size-federated	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.240997	94	EXECUTED	9:43c0c1055b6761b4b3e89de76d612ccf	modifyDataType columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; modifyDataType columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT		\N	4.23.2	\N	\N	5577223747
13.0.0-KEYCLOAK-17992-recreate-constraints	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.246217	95	MARK_RAN	9:8bd711fd0330f4fe980494ca43ab1139	addNotNullConstraint columnName=CLIENT_ID, tableName=CLIENT_SCOPE_CLIENT; addNotNullConstraint columnName=SCOPE_ID, tableName=CLIENT_SCOPE_CLIENT; addPrimaryKey constraintName=C_CLI_SCOPE_BIND, tableName=CLIENT_SCOPE_CLIENT; createIndex indexName=...		\N	4.23.2	\N	\N	5577223747
json-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-13.0.0.xml	2026-11-25 03:27:09.259948	96	EXECUTED	9:e07d2bc0970c348bb06fb63b1f82ddbf	addColumn tableName=REALM_ATTRIBUTE; update tableName=REALM_ATTRIBUTE; dropColumn columnName=VALUE, tableName=REALM_ATTRIBUTE; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=REALM_ATTRIBUTE		\N	4.23.2	\N	\N	5577223747
14.0.0-KEYCLOAK-11019	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.286546	97	EXECUTED	9:24fb8611e97f29989bea412aa38d12b7	createIndex indexName=IDX_OFFLINE_CSS_PRELOAD, tableName=OFFLINE_CLIENT_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USER, tableName=OFFLINE_USER_SESSION; createIndex indexName=IDX_OFFLINE_USS_BY_USERSESS, tableName=OFFLINE_USER_SESSION		\N	4.23.2	\N	\N	5577223747
14.0.0-KEYCLOAK-18286	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.292027	98	MARK_RAN	9:259f89014ce2506ee84740cbf7163aa7	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
14.0.0-KEYCLOAK-18286-revert	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.362571	99	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
14.0.0-KEYCLOAK-18286-supported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.398776	100	EXECUTED	9:60ca84a0f8c94ec8c3504a5a3bc88ee8	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
14.0.0-KEYCLOAK-18286-unsupported-dbs	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.405356	101	MARK_RAN	9:d3d977031d431db16e2c181ce49d73e9	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
KEYCLOAK-17267-add-index-to-user-attributes	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.428854	102	EXECUTED	9:0b305d8d1277f3a89a0a53a659ad274c	createIndex indexName=IDX_USER_ATTRIBUTE_NAME, tableName=USER_ATTRIBUTE		\N	4.23.2	\N	\N	5577223747
KEYCLOAK-18146-add-saml-art-binding-identifier	keycloak	META-INF/jpa-changelog-14.0.0.xml	2026-11-25 03:27:09.436751	103	EXECUTED	9:2c374ad2cdfe20e2905a84c8fac48460	customChange		\N	4.23.2	\N	\N	5577223747
15.0.0-KEYCLOAK-18467	keycloak	META-INF/jpa-changelog-15.0.0.xml	2026-11-25 03:27:09.447819	104	EXECUTED	9:47a760639ac597360a8219f5b768b4de	addColumn tableName=REALM_LOCALIZATIONS; update tableName=REALM_LOCALIZATIONS; dropColumn columnName=TEXTS, tableName=REALM_LOCALIZATIONS; renameColumn newColumnName=TEXTS, oldColumnName=TEXTS_NEW, tableName=REALM_LOCALIZATIONS; addNotNullConstrai...		\N	4.23.2	\N	\N	5577223747
17.0.0-9562	keycloak	META-INF/jpa-changelog-17.0.0.xml	2026-11-25 03:27:09.460714	105	EXECUTED	9:a6272f0576727dd8cad2522335f5d99e	createIndex indexName=IDX_USER_SERVICE_ACCOUNT, tableName=USER_ENTITY		\N	4.23.2	\N	\N	5577223747
18.0.0-10625-IDX_ADMIN_EVENT_TIME	keycloak	META-INF/jpa-changelog-18.0.0.xml	2026-11-25 03:27:09.471547	106	EXECUTED	9:015479dbd691d9cc8669282f4828c41d	createIndex indexName=IDX_ADMIN_EVENT_TIME, tableName=ADMIN_EVENT_ENTITY		\N	4.23.2	\N	\N	5577223747
19.0.0-10135	keycloak	META-INF/jpa-changelog-19.0.0.xml	2026-11-25 03:27:09.478714	107	EXECUTED	9:9518e495fdd22f78ad6425cc30630221	customChange		\N	4.23.2	\N	\N	5577223747
20.0.0-12964-supported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-11-25 03:27:09.490799	108	EXECUTED	9:e5f243877199fd96bcc842f27a1656ac	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.23.2	\N	\N	5577223747
20.0.0-12964-unsupported-dbs	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-11-25 03:27:09.494058	109	MARK_RAN	9:1a6fcaa85e20bdeae0a9ce49b41946a5	createIndex indexName=IDX_GROUP_ATT_BY_NAME_VALUE, tableName=GROUP_ATTRIBUTE		\N	4.23.2	\N	\N	5577223747
client-attributes-string-accomodation-fixed	keycloak	META-INF/jpa-changelog-20.0.0.xml	2026-11-25 03:27:09.506506	110	EXECUTED	9:3f332e13e90739ed0c35b0b25b7822ca	addColumn tableName=CLIENT_ATTRIBUTES; update tableName=CLIENT_ATTRIBUTES; dropColumn columnName=VALUE, tableName=CLIENT_ATTRIBUTES; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=CLIENT_ATTRIBUTES		\N	4.23.2	\N	\N	5577223747
21.0.2-17277	keycloak	META-INF/jpa-changelog-21.0.2.xml	2026-11-25 03:27:09.514112	111	EXECUTED	9:7ee1f7a3fb8f5588f171fb9a6ab623c0	customChange		\N	4.23.2	\N	\N	5577223747
21.1.0-19404	keycloak	META-INF/jpa-changelog-21.1.0.xml	2026-11-25 03:27:09.572208	112	EXECUTED	9:3d7e830b52f33676b9d64f7f2b2ea634	modifyDataType columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=LOGIC, tableName=RESOURCE_SERVER_POLICY; modifyDataType columnName=POLICY_ENFORCE_MODE, tableName=RESOURCE_SERVER		\N	4.23.2	\N	\N	5577223747
21.1.0-19404-2	keycloak	META-INF/jpa-changelog-21.1.0.xml	2026-11-25 03:27:09.577185	113	MARK_RAN	9:627d032e3ef2c06c0e1f73d2ae25c26c	addColumn tableName=RESOURCE_SERVER_POLICY; update tableName=RESOURCE_SERVER_POLICY; dropColumn columnName=DECISION_STRATEGY, tableName=RESOURCE_SERVER_POLICY; renameColumn newColumnName=DECISION_STRATEGY, oldColumnName=DECISION_STRATEGY_NEW, tabl...		\N	4.23.2	\N	\N	5577223747
22.0.0-17484-updated	keycloak	META-INF/jpa-changelog-22.0.0.xml	2026-11-25 03:27:09.586166	114	EXECUTED	9:90af0bfd30cafc17b9f4d6eccd92b8b3	customChange		\N	4.23.2	\N	\N	5577223747
22.0.5-24031	keycloak	META-INF/jpa-changelog-22.0.0.xml	2026-11-25 03:27:09.589325	115	MARK_RAN	9:a60d2d7b315ec2d3eba9e2f145f9df28	customChange		\N	4.23.2	\N	\N	5577223747
23.0.0-12062	keycloak	META-INF/jpa-changelog-23.0.0.xml	2026-11-25 03:27:09.598948	116	EXECUTED	9:2168fbe728fec46ae9baf15bf80927b8	addColumn tableName=COMPONENT_CONFIG; update tableName=COMPONENT_CONFIG; dropColumn columnName=VALUE, tableName=COMPONENT_CONFIG; renameColumn newColumnName=VALUE, oldColumnName=VALUE_NEW, tableName=COMPONENT_CONFIG		\N	4.23.2	\N	\N	5577223747
23.0.0-17258	keycloak	META-INF/jpa-changelog-23.0.0.xml	2026-11-25 03:27:09.606377	117	EXECUTED	9:36506d679a83bbfda85a27ea1864dca8	addColumn tableName=EVENT_ENTITY		\N	4.23.2	\N	\N	5577223747
18.0.15-30992-index-consent	keycloak	META-INF/jpa-changelog-18.0.15.xml	2026-11-25 17:32:14.871219	118	EXECUTED	9:80071ede7a05604b1f4906f3bf3b00f0	createIndex indexName=IDX_USCONSENT_SCOPE_ID, tableName=USER_CONSENT_CLIENT_SCOPE		\N	4.29.1	\N	\N	5627934518
24.0.0-9758	keycloak	META-INF/jpa-changelog-24.0.0.xml	2026-11-25 17:32:15.451012	119	EXECUTED	9:502c557a5189f600f0f445a9b49ebbce	addColumn tableName=USER_ATTRIBUTE; addColumn tableName=FED_USER_ATTRIBUTE; createIndex indexName=USER_ATTR_LONG_VALUES, tableName=USER_ATTRIBUTE; createIndex indexName=FED_USER_ATTR_LONG_VALUES, tableName=FED_USER_ATTRIBUTE; createIndex indexName...		\N	4.29.1	\N	\N	5627934518
24.0.0-9758-2	keycloak	META-INF/jpa-changelog-24.0.0.xml	2026-11-25 17:32:15.493555	120	EXECUTED	9:bf0fdee10afdf597a987adbf291db7b2	customChange		\N	4.29.1	\N	\N	5627934518
24.0.0-26618-drop-index-if-present	keycloak	META-INF/jpa-changelog-24.0.0.xml	2026-11-25 17:32:15.513564	121	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	5627934518
24.0.0-26618-reindex	keycloak	META-INF/jpa-changelog-24.0.0.xml	2026-11-25 17:32:15.676343	122	EXECUTED	9:08707c0f0db1cef6b352db03a60edc7f	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	5627934518
24.0.2-27228	keycloak	META-INF/jpa-changelog-24.0.2.xml	2026-11-25 17:32:15.702389	123	EXECUTED	9:eaee11f6b8aa25d2cc6a84fb86fc6238	customChange		\N	4.29.1	\N	\N	5627934518
24.0.2-27967-drop-index-if-present	keycloak	META-INF/jpa-changelog-24.0.2.xml	2026-11-25 17:32:15.71848	124	MARK_RAN	9:04baaf56c116ed19951cbc2cca584022	dropIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	5627934518
24.0.2-27967-reindex	keycloak	META-INF/jpa-changelog-24.0.2.xml	2026-11-25 17:32:15.736402	125	MARK_RAN	9:d3d977031d431db16e2c181ce49d73e9	createIndex indexName=IDX_CLIENT_ATT_BY_NAME_VALUE, tableName=CLIENT_ATTRIBUTES		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-tables	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:15.787896	126	EXECUTED	9:deda2df035df23388af95bbd36c17cef	addColumn tableName=OFFLINE_USER_SESSION; addColumn tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-creation	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.068403	127	EXECUTED	9:3e96709818458ae49f3c679ae58d263a	createIndex indexName=IDX_OFFLINE_USS_BY_LAST_SESSION_REFRESH, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-cleanup-uss-createdon	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.317628	128	EXECUTED	9:78ab4fc129ed5e8265dbcc3485fba92f	dropIndex indexName=IDX_OFFLINE_USS_CREATEDON, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-cleanup-uss-preload	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.422855	129	EXECUTED	9:de5f7c1f7e10994ed8b62e621d20eaab	dropIndex indexName=IDX_OFFLINE_USS_PRELOAD, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-cleanup-uss-by-usersess	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.509027	130	EXECUTED	9:6eee220d024e38e89c799417ec33667f	dropIndex indexName=IDX_OFFLINE_USS_BY_USERSESS, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-cleanup-css-preload	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.578291	131	EXECUTED	9:5411d2fb2891d3e8d63ddb55dfa3c0c9	dropIndex indexName=IDX_OFFLINE_CSS_PRELOAD, tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-2-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.590664	132	MARK_RAN	9:b7ef76036d3126bb83c2423bf4d449d6	createIndex indexName=IDX_OFFLINE_USS_BY_BROKER_SESSION_ID, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-28265-index-2-not-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.705222	133	EXECUTED	9:23396cf51ab8bc1ae6f0cac7f9f6fcf7	createIndex indexName=IDX_OFFLINE_USS_BY_BROKER_SESSION_ID, tableName=OFFLINE_USER_SESSION		\N	4.29.1	\N	\N	5627934518
25.0.0-org	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.900999	134	EXECUTED	9:5c859965c2c9b9c72136c360649af157	createTable tableName=ORG; addUniqueConstraint constraintName=UK_ORG_NAME, tableName=ORG; addUniqueConstraint constraintName=UK_ORG_GROUP, tableName=ORG; createTable tableName=ORG_DOMAIN		\N	4.29.1	\N	\N	5627934518
unique-consentuser	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.975759	135	EXECUTED	9:5857626a2ea8767e9a6c66bf3a2cb32f	customChange; dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_LOCAL_CONSENT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_EXTERNAL_CONSENT, tableName=...		\N	4.29.1	\N	\N	5627934518
unique-consentuser-mysql	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:16.980226	136	MARK_RAN	9:b79478aad5adaa1bc428e31563f55e8e	customChange; dropUniqueConstraint constraintName=UK_JKUWUVD56ONTGSUHOGM8UEWRT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_LOCAL_CONSENT, tableName=USER_CONSENT; addUniqueConstraint constraintName=UK_EXTERNAL_CONSENT, tableName=...		\N	4.29.1	\N	\N	5627934518
25.0.0-28861-index-creation	keycloak	META-INF/jpa-changelog-25.0.0.xml	2026-11-25 17:32:17.168016	137	EXECUTED	9:b9acb58ac958d9ada0fe12a5d4794ab1	createIndex indexName=IDX_PERM_TICKET_REQUESTER, tableName=RESOURCE_SERVER_PERM_TICKET; createIndex indexName=IDX_PERM_TICKET_OWNER, tableName=RESOURCE_SERVER_PERM_TICKET		\N	4.29.1	\N	\N	5627934518
26.0.0-org-alias	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.195656	138	EXECUTED	9:6ef7d63e4412b3c2d66ed179159886a4	addColumn tableName=ORG; update tableName=ORG; addNotNullConstraint columnName=ALIAS, tableName=ORG; addUniqueConstraint constraintName=UK_ORG_ALIAS, tableName=ORG		\N	4.29.1	\N	\N	5627934518
26.0.0-org-group	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.219277	139	EXECUTED	9:da8e8087d80ef2ace4f89d8c5b9ca223	addColumn tableName=KEYCLOAK_GROUP; update tableName=KEYCLOAK_GROUP; addNotNullConstraint columnName=TYPE, tableName=KEYCLOAK_GROUP; customChange		\N	4.29.1	\N	\N	5627934518
26.0.0-org-indexes	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.322676	140	EXECUTED	9:79b05dcd610a8c7f25ec05135eec0857	createIndex indexName=IDX_ORG_DOMAIN_ORG_ID, tableName=ORG_DOMAIN		\N	4.29.1	\N	\N	5627934518
26.0.0-org-group-membership	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.363421	141	EXECUTED	9:a6ace2ce583a421d89b01ba2a28dc2d4	addColumn tableName=USER_GROUP_MEMBERSHIP; update tableName=USER_GROUP_MEMBERSHIP; addNotNullConstraint columnName=MEMBERSHIP_TYPE, tableName=USER_GROUP_MEMBERSHIP		\N	4.29.1	\N	\N	5627934518
31296-persist-revoked-access-tokens	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.39588	142	EXECUTED	9:64ef94489d42a358e8304b0e245f0ed4	createTable tableName=REVOKED_TOKEN; addPrimaryKey constraintName=CONSTRAINT_RT, tableName=REVOKED_TOKEN		\N	4.29.1	\N	\N	5627934518
31725-index-persist-revoked-access-tokens	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.469797	143	EXECUTED	9:b994246ec2bf7c94da881e1d28782c7b	createIndex indexName=IDX_REV_TOKEN_ON_EXPIRE, tableName=REVOKED_TOKEN		\N	4.29.1	\N	\N	5627934518
26.0.0-idps-for-login	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.668117	144	EXECUTED	9:51f5fffadf986983d4bd59582c6c1604	addColumn tableName=IDENTITY_PROVIDER; createIndex indexName=IDX_IDP_REALM_ORG, tableName=IDENTITY_PROVIDER; createIndex indexName=IDX_IDP_FOR_LOGIN, tableName=IDENTITY_PROVIDER; customChange		\N	4.29.1	\N	\N	5627934518
26.0.0-32583-drop-redundant-index-on-client-session	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.720219	145	EXECUTED	9:24972d83bf27317a055d234187bb4af9	dropIndex indexName=IDX_US_SESS_ID_ON_CL_SESS, tableName=OFFLINE_CLIENT_SESSION		\N	4.29.1	\N	\N	5627934518
26.0.0.32582-remove-tables-user-session-user-session-note-and-client-session	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.763473	146	EXECUTED	9:febdc0f47f2ed241c59e60f58c3ceea5	dropTable tableName=CLIENT_SESSION_ROLE; dropTable tableName=CLIENT_SESSION_NOTE; dropTable tableName=CLIENT_SESSION_PROT_MAPPER; dropTable tableName=CLIENT_SESSION_AUTH_STATUS; dropTable tableName=CLIENT_USER_SESSION_NOTE; dropTable tableName=CLI...		\N	4.29.1	\N	\N	5627934518
26.0.0-33201-org-redirect-url	keycloak	META-INF/jpa-changelog-26.0.0.xml	2026-11-25 17:32:17.773235	147	EXECUTED	9:4d0e22b0ac68ebe9794fa9cb752ea660	addColumn tableName=ORG		\N	4.29.1	\N	\N	5627934518
26.0.6-34013	keycloak	META-INF/jpa-changelog-26.0.6.xml	2026-11-25 17:32:17.79377	148	EXECUTED	9:e6b686a15759aef99a6d758a5c4c6a26	addColumn tableName=ADMIN_EVENT_ENTITY		\N	4.29.1	\N	\N	5627934518
\.


--
-- Data for Name: databasechangeloglock; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.databasechangeloglock (id, locked, lockgranted, lockedby) FROM stdin;
1	f	\N	\N
1000	f	\N	\N
1001	f	\N	\N
\.


--
-- Data for Name: default_client_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.default_client_scope (realm_id, scope_id, default_scope) FROM stdin;
e3151691-3228-4aa4-9232-14a3aea0fa15	77d75afc-ab4d-47c1-adc5-cbc7566ad11e	f
e3151691-3228-4aa4-9232-14a3aea0fa15	68be91cd-b215-48fc-b073-fc65c46ece52	t
e3151691-3228-4aa4-9232-14a3aea0fa15	305b0628-2d59-4d42-a5ab-9a4fc2455539	t
e3151691-3228-4aa4-9232-14a3aea0fa15	4c094a76-9555-4931-ba88-9c6782f642e7	t
e3151691-3228-4aa4-9232-14a3aea0fa15	0f55709b-6201-402e-9d92-8eafc73c7017	f
e3151691-3228-4aa4-9232-14a3aea0fa15	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a	f
e3151691-3228-4aa4-9232-14a3aea0fa15	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe	t
e3151691-3228-4aa4-9232-14a3aea0fa15	f83b4e5f-5622-4362-b2be-358da0bfd3ec	t
e3151691-3228-4aa4-9232-14a3aea0fa15	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d	f
e3151691-3228-4aa4-9232-14a3aea0fa15	b2fbfb88-8d75-4b07-917a-9bc94f983541	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	927682e7-8a46-457b-a643-315a68dc54a8	f
2044e284-f44b-4504-a5fc-0c57fb95ecf1	002dc7f0-6f04-44d9-ae6e-559f1884106b	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	2614db29-c42d-43c6-8775-0fcd89b72ebb	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	9cfad69a-e30f-4f34-a64d-2ef70386bbbc	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6	f
2044e284-f44b-4504-a5fc-0c57fb95ecf1	0bd42dc1-6bc3-4e68-8327-aeccec7f185a	f
2044e284-f44b-4504-a5fc-0c57fb95ecf1	12420548-ab78-44a3-814a-5322c5b01aa6	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	ab506a43-3d06-4e7d-8e56-c3380315572a	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	8082d742-f8ee-4d1d-ac3c-fa63d635e32e	f
2044e284-f44b-4504-a5fc-0c57fb95ecf1	39c0ec50-1107-4746-8759-4b018c09df23	t
e3151691-3228-4aa4-9232-14a3aea0fa15	62a32603-f77c-4540-a6dc-d9730b2440a8	t
2044e284-f44b-4504-a5fc-0c57fb95ecf1	8e31c01a-d92c-4e8f-bf27-2cb76b48b697	t
\.


--
-- Data for Name: event_entity; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.event_entity (id, client_id, details_json, error, ip_address, realm_id, session_id, event_time, type, user_id, details_json_long_value) FROM stdin;
\.


--
-- Data for Name: fed_user_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_attribute (id, name, user_id, realm_id, storage_provider_id, value, long_value_hash, long_value_hash_lower_case, long_value) FROM stdin;
\.


--
-- Data for Name: fed_user_consent; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_consent (id, client_id, user_id, realm_id, storage_provider_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: fed_user_consent_cl_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_consent_cl_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: fed_user_credential; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_credential (id, salt, type, created_date, user_id, realm_id, storage_provider_id, user_label, secret_data, credential_data, priority) FROM stdin;
\.


--
-- Data for Name: fed_user_group_membership; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_group_membership (group_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_required_action; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_required_action (required_action, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: fed_user_role_mapping; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.fed_user_role_mapping (role_id, user_id, realm_id, storage_provider_id) FROM stdin;
\.


--
-- Data for Name: federated_identity; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.federated_identity (identity_provider, realm_id, federated_user_id, federated_username, token, user_id) FROM stdin;
\.


--
-- Data for Name: federated_user; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.federated_user (id, storage_provider_id, realm_id) FROM stdin;
\.


--
-- Data for Name: flyway_schema_history; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.flyway_schema_history (installed_rank, version, description, type, script, checksum, installed_by, installed_on, execution_time, success) FROM stdin;
\.


--
-- Data for Name: group_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.group_attribute (id, name, value, group_id) FROM stdin;
\.


--
-- Data for Name: group_role_mapping; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.group_role_mapping (role_id, group_id) FROM stdin;
\.


--
-- Data for Name: identity_provider; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.identity_provider (internal_id, enabled, provider_alias, provider_id, store_token, authenticate_by_default, realm_id, add_token_role, trust_email, first_broker_login_flow_id, post_broker_login_flow_id, provider_display_name, link_only, organization_id, hide_on_login) FROM stdin;
\.


--
-- Data for Name: identity_provider_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.identity_provider_config (identity_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: identity_provider_mapper; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.identity_provider_mapper (id, name, idp_alias, idp_mapper_name, realm_id) FROM stdin;
\.


--
-- Data for Name: idp_mapper_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.idp_mapper_config (idp_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: keycloak_group; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.keycloak_group (id, name, parent_group, realm_id, type) FROM stdin;
\.


--
-- Data for Name: keycloak_role; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.keycloak_role (id, client_realm_constraint, client_role, description, name, realm_id, client, realm) FROM stdin;
df83d39e-14ec-4561-8362-c24cbad0cfa8	e3151691-3228-4aa4-9232-14a3aea0fa15	f	${role_default-roles}	default-roles-master	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	\N
758eb851-0560-4cae-a187-dcda2631cd25	e3151691-3228-4aa4-9232-14a3aea0fa15	f	${role_create-realm}	create-realm	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	\N
a003a2cf-cf0c-4048-8fbd-c418b7624249	e3151691-3228-4aa4-9232-14a3aea0fa15	f	${role_admin}	admin	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	\N
7bab3000-f39e-4deb-81ce-4ac794dc6762	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_create-client}	create-client	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
bc1bdd10-4427-49df-84ea-535f5917ad7d	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-realm}	view-realm	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
a0b2345d-e331-4a60-8d92-83a48a50edf4	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-users}	view-users	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
64a62cba-bc9a-4386-97d3-22be31f23f87	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-clients}	view-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
a7bc2d50-c9af-457d-9a7c-e6730d671f9f	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-events}	view-events	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
312eedcb-0e0d-463d-a359-e6f73c735f47	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-identity-providers}	view-identity-providers	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
ece96341-0e56-4db2-8e78-4abc4951a054	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_view-authorization}	view-authorization	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
3b433bb1-df04-4ebf-af7b-e3c18a3dc5ed	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-realm}	manage-realm	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
09f45bed-7906-4a81-9c5b-a4d0dfbc1ded	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-users}	manage-users	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
64534a00-4e4f-484d-85ef-18e12ed05609	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-clients}	manage-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
74047f09-9b9d-42cb-a1b6-5a18e24b3529	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-events}	manage-events	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
7cf2efd1-e2da-45ba-af76-db46ee3df440	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-identity-providers}	manage-identity-providers	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
fcee795c-25b2-4b99-8cbf-ce41a94b034a	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_manage-authorization}	manage-authorization	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
8b0c0748-5ebb-4880-9c3d-53e6c5f5bf68	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_query-users}	query-users	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
b13f39e6-2abb-4faa-b1e2-ed5912daf4fc	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_query-clients}	query-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
1df28bb7-6f81-4117-842c-68739b9df495	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_query-realms}	query-realms	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
e829730c-94e2-4108-a89a-a87a0c364353	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_query-groups}	query-groups	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
4286ae3d-5ec3-44ac-a9e6-f09668564b0a	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_view-profile}	view-profile	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
8737aa03-1bc6-4a33-ae03-85f66c09444c	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_manage-account}	manage-account	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
eef0e7d0-e3cd-47db-94f0-93a801ae0f0e	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_manage-account-links}	manage-account-links	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
246cbca4-6b1b-4252-a847-ad896cb12c9b	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_view-applications}	view-applications	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
f7b71fd8-1ec0-46c9-b26d-c1baf1335516	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_view-consent}	view-consent	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
79ef102b-a15b-4874-9d44-b47bd8663a92	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_manage-consent}	manage-consent	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
1b80bfdc-46cd-4184-b1a6-1f5a90778983	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_view-groups}	view-groups	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
a4c70cc7-e974-4ad6-80c6-887044698ba2	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	t	${role_delete-account}	delete-account	e3151691-3228-4aa4-9232-14a3aea0fa15	2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	\N
2b77af91-a976-4364-a31a-18d877b2dd61	279e094a-e787-4139-b397-1ed01d1fd55d	t	${role_read-token}	read-token	e3151691-3228-4aa4-9232-14a3aea0fa15	279e094a-e787-4139-b397-1ed01d1fd55d	\N
3618a8b6-c445-4754-9c72-874c44477940	edb8f59e-09f7-478e-b587-5da906e30d62	t	${role_impersonation}	impersonation	e3151691-3228-4aa4-9232-14a3aea0fa15	edb8f59e-09f7-478e-b587-5da906e30d62	\N
111a41c3-8866-4169-9fec-12c0685921d2	e3151691-3228-4aa4-9232-14a3aea0fa15	f	${role_offline-access}	offline_access	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	\N
b7e5fcb6-d57a-448d-a3b3-e92762ddadff	e3151691-3228-4aa4-9232-14a3aea0fa15	f	${role_uma_authorization}	uma_authorization	e3151691-3228-4aa4-9232-14a3aea0fa15	\N	\N
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f	${role_default-roles}	default-roles-retail	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N	\N
1d5d0084-1568-4729-ba67-0b7c16005d21	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_create-client}	create-client	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
843c4cc9-587e-4b78-a381-7c2d6d4de761	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-realm}	view-realm	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
bdd2aa61-4cc6-4fa5-8654-8d2047a11365	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-users}	view-users	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
112b285f-a02c-4041-9e25-f01222967200	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-clients}	view-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
7efca981-a089-4bdf-a113-b9a1a5f41af1	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-events}	view-events	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
f30366f2-6611-4d69-8202-eff4debd6296	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-identity-providers}	view-identity-providers	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
9870b1e4-3bef-4604-96f4-e83db5b2749e	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_view-authorization}	view-authorization	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
8d939f1a-0524-46bd-b446-f1b7e78e4d72	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-realm}	manage-realm	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
f8fe1b08-6127-4e36-b93c-9b990080b17a	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-users}	manage-users	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
a28a431c-4bad-4c9c-804f-0bdfea596c2d	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-clients}	manage-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
89dc811b-4e96-4301-bc50-2b0d7d503cc2	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-events}	manage-events	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
2eeaf3e1-85f3-42a5-9418-00e997844515	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-identity-providers}	manage-identity-providers	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
c5811b4c-fa22-42a6-86c1-f40697947a43	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_manage-authorization}	manage-authorization	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
cd165409-9012-48fd-91ed-2ea3e743863d	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_query-users}	query-users	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
f1b40824-3b97-4247-9322-b0c1b3b88dca	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_query-clients}	query-clients	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
e9512213-5f7e-45fa-87f0-448e4bec1625	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_query-realms}	query-realms	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
fbe110af-b529-4e70-aa2e-4ded98351848	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_query-groups}	query-groups	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
d5934090-20f6-4f6b-962d-c4f48881d35b	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_realm-admin}	realm-admin	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
1548bf5a-12fe-419a-baf0-f8553946f4ea	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_create-client}	create-client	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
e776b6a6-a5bd-4e80-9c19-3687b4c6be7b	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-realm}	view-realm	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
2796307c-607e-4b20-824b-81c646e07338	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-users}	view-users	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
47372365-0b90-4400-8d49-d70c4d5fea28	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-clients}	view-clients	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
4d558e08-25af-455f-a176-566952e1525d	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-events}	view-events	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
80d1767e-64c8-469d-a7b5-b929ee084a1a	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-identity-providers}	view-identity-providers	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
3c6052ba-ff66-4100-96ba-90e8737e43cd	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_view-authorization}	view-authorization	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
ebc5b7b2-195b-44ed-9d25-604db2b5b67f	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-realm}	manage-realm	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
771a9ef2-e76c-436e-8ce3-82e8e5022ed0	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-users}	manage-users	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
183ea97a-c8dd-42ef-b50c-dca3651aa2e2	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-clients}	manage-clients	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
218c0eee-ed0e-440e-b1f6-624c24d9e924	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-events}	manage-events	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
1587cc9c-f038-42dd-852d-6d952d90be31	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-identity-providers}	manage-identity-providers	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
e26a6417-0506-4dcb-9f32-618cc1824975	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_manage-authorization}	manage-authorization	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
07851ef0-3c50-4db2-85e0-6e76c23b5d6c	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_query-users}	query-users	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
cc2834b6-0b0e-4f4f-bb8b-e29d849283b9	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_query-clients}	query-clients	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
211245ad-bf5a-43d1-98d9-94cb89a9e894	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_query-realms}	query-realms	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
7cb9d48b-1cb5-468a-8539-7ca679658093	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_query-groups}	query-groups	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
e957aa77-2535-4261-9117-3e007429f9e7	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_view-profile}	view-profile	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
80680193-a722-4e8f-b978-d296cdbd9142	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_manage-account}	manage-account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
9948d5ff-f0dd-4c73-9df7-13e550546c41	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_manage-account-links}	manage-account-links	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
1671adfd-92b3-45d5-8701-1d612a229a2f	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_view-applications}	view-applications	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
a1b87237-f870-4186-90e0-bb99cb90f9fa	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_view-consent}	view-consent	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
1eb15d28-982b-4fe4-b632-5f3ddcbc6471	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_manage-consent}	manage-consent	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
9a4ad5d7-06c6-4e3d-bdc3-d22ddbccd10c	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_view-groups}	view-groups	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
b3b425fb-6915-48c1-abc4-841c421c786b	cbd8d6a4-4910-4b39-b666-f9ccd939662b	t	${role_delete-account}	delete-account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	cbd8d6a4-4910-4b39-b666-f9ccd939662b	\N
616d85de-6ebb-45c0-a323-527f4c32eb70	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	t	${role_impersonation}	impersonation	e3151691-3228-4aa4-9232-14a3aea0fa15	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	\N
eb33d5a6-91e7-4832-9804-c01b8fcd7e4e	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	t	${role_impersonation}	impersonation	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5bb532ad-25c6-4b2f-b98d-e60ca794dcba	\N
522950b2-516c-4140-a40e-163af9d16f3d	966d9364-91fe-4f6c-bc1c-fc4c9de4243b	t	${role_read-token}	read-token	2044e284-f44b-4504-a5fc-0c57fb95ecf1	966d9364-91fe-4f6c-bc1c-fc4c9de4243b	\N
abd709c0-08e2-4f7a-85b6-66a4eb3acfbb	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f	${role_offline-access}	offline_access	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N	\N
3b8adeb7-d4a0-4bec-82a0-372a20023354	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f	${role_uma_authorization}	uma_authorization	2044e284-f44b-4504-a5fc-0c57fb95ecf1	\N	\N
\.


--
-- Data for Name: migration_model; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.migration_model (id, version, update_time) FROM stdin;
abtlp	23.0.6	1795577229
m4eb8	26.0.8	1795627940
\.


--
-- Data for Name: offline_client_session; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.offline_client_session (user_session_id, client_id, offline_flag, "timestamp", data, client_storage_provider, external_client_id, version) FROM stdin;
\.


--
-- Data for Name: offline_user_session; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.offline_user_session (user_session_id, user_id, realm_id, created_on, offline_flag, data, last_session_refresh, broker_session_id, version) FROM stdin;
\.


--
-- Data for Name: org; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.org (id, enabled, realm_id, group_id, name, description, alias, redirect_url) FROM stdin;
\.


--
-- Data for Name: org_domain; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.org_domain (id, name, verified, org_id) FROM stdin;
\.


--
-- Data for Name: policy_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.policy_config (policy_id, name, value) FROM stdin;
\.


--
-- Data for Name: protocol_mapper; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.protocol_mapper (id, name, protocol, protocol_mapper_name, client_id, client_scope_id) FROM stdin;
84c78a38-9a35-45c5-b3b3-074fd4e781ea	audience resolve	openid-connect	oidc-audience-resolve-mapper	e6e21d37-0f12-436a-9270-a9e852e60eb0	\N
51422092-d9fe-433b-a65f-5c9e12be8cee	locale	openid-connect	oidc-usermodel-attribute-mapper	c2048c7d-dfbf-459c-a021-6f991ec1048d	\N
a0a8741c-ad38-4198-bb65-b687f6417374	role list	saml	saml-role-list-mapper	\N	68be91cd-b215-48fc-b073-fc65c46ece52
e63cd6c5-b940-457f-b1f9-9953f14d4e64	full name	openid-connect	oidc-full-name-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
64ba3810-5ef8-49ec-a651-def4b4e6662a	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
361e5665-37b2-46c6-8205-0366c6fc2e67	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
e8c5550f-d44f-4813-9b61-c1856eaa22c8	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
52af7ad9-947f-4cd0-acea-74ad2bba1548	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
1ef848a1-13db-480f-8e38-8539a3935c3f	username	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
f9fc2b93-78eb-431c-86ea-a7810b0aa468	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
a0ab1653-cea9-498c-b20d-198e70790658	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
799c6058-d879-4f94-a04e-6cfd63951146	website	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
976ba3cc-31f4-44ff-9e5c-5792b29e182e	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
92f3b6f0-f487-48f5-8be0-99d8f3aee976	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
010639fd-ef62-474b-aaf8-bbdd25f4c926	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
9024bcd0-2249-4549-90d6-333fdcb9fa9e	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	305b0628-2d59-4d42-a5ab-9a4fc2455539
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	email	openid-connect	oidc-usermodel-attribute-mapper	\N	4c094a76-9555-4931-ba88-9c6782f642e7
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	email verified	openid-connect	oidc-usermodel-property-mapper	\N	4c094a76-9555-4931-ba88-9c6782f642e7
e077ea63-16ed-4808-ac96-62faad86495e	address	openid-connect	oidc-address-mapper	\N	0f55709b-6201-402e-9d92-8eafc73c7017
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a
02798036-66de-47c5-826f-dd01ee695210	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	b72785aa-d5af-47eb-8d0c-9aa2f3cc7e2a
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe
343a434b-09fb-4f3a-b00c-8dd693ef4d40	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe
d5d499a1-d913-4292-96fc-ac1568bf51af	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	e8e8aa0f-dffb-4c35-b967-75fdf3ad1abe
fd5307f0-983e-4c45-8e40-9664cf8dd81b	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	f83b4e5f-5622-4362-b2be-358da0bfd3ec
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d
37c78e50-f118-440b-aae2-5172694cc90d	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	f30260d9-74c0-4d81-acfb-ee85a5bcfd8d
7e3f5d67-bb6b-49d2-97ce-b892caba013c	acr loa level	openid-connect	oidc-acr-mapper	\N	b2fbfb88-8d75-4b07-917a-9bc94f983541
9b4032de-e8ff-45d8-897a-e534d21c2b5d	audience resolve	openid-connect	oidc-audience-resolve-mapper	3901e0ab-0ee9-4e21-99b7-35226b768d65	\N
37b9dd00-d819-41fc-a696-61309929e1f7	role list	saml	saml-role-list-mapper	\N	002dc7f0-6f04-44d9-ae6e-559f1884106b
b4e82f31-4a24-4bc9-9511-1ac7e5f5e49a	full name	openid-connect	oidc-full-name-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	family name	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
3b7e1fa2-b364-4e38-8df6-74f0538d485f	given name	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	middle name	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
30728699-6ff3-4767-a7e9-d423fe6afe46	nickname	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	username	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
a3039441-6a7f-4265-a63a-b256000bdf96	profile	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
69c1165d-b26c-49bb-80ac-da8462564ada	picture	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
8710d886-5963-44c1-a6d7-62a70b1fd1d1	website	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
84564d55-4e46-4f15-898b-d357f1ac50fa	gender	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
fe03c124-96f5-418b-ae10-1df7cb2a9f17	birthdate	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	zoneinfo	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
55d5d8a9-08dd-4261-ab7a-5ef81833103a	locale	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
2d03e339-cf02-4f22-b7a5-8702767a2718	updated at	openid-connect	oidc-usermodel-attribute-mapper	\N	2614db29-c42d-43c6-8775-0fcd89b72ebb
ad477b98-3936-4a08-b159-53272fd0c31d	email	openid-connect	oidc-usermodel-attribute-mapper	\N	9cfad69a-e30f-4f34-a64d-2ef70386bbbc
c1b17726-18fa-4e80-ab90-88a4dd24e239	email verified	openid-connect	oidc-usermodel-property-mapper	\N	9cfad69a-e30f-4f34-a64d-2ef70386bbbc
6ebf64a9-1f4c-4077-9602-56f2298176e4	address	openid-connect	oidc-address-mapper	\N	4f2cc9a6-8f45-4aa1-a2f7-c91e5c00f0e6
eff94194-6057-4c97-aab3-be54b1228b9f	phone number	openid-connect	oidc-usermodel-attribute-mapper	\N	0bd42dc1-6bc3-4e68-8327-aeccec7f185a
fc492e89-b529-4bd9-beca-27319a3cdf9e	phone number verified	openid-connect	oidc-usermodel-attribute-mapper	\N	0bd42dc1-6bc3-4e68-8327-aeccec7f185a
d246cf79-6f51-4040-9dc5-81c8852d6d86	realm roles	openid-connect	oidc-usermodel-realm-role-mapper	\N	12420548-ab78-44a3-814a-5322c5b01aa6
cdd83d36-6656-425c-824c-bab6827ab9d4	client roles	openid-connect	oidc-usermodel-client-role-mapper	\N	12420548-ab78-44a3-814a-5322c5b01aa6
2386f15b-54d6-43e2-938c-15a73191cbae	audience resolve	openid-connect	oidc-audience-resolve-mapper	\N	12420548-ab78-44a3-814a-5322c5b01aa6
38b2797b-dbeb-4a12-8255-c359aa233f6e	allowed web origins	openid-connect	oidc-allowed-origins-mapper	\N	ab506a43-3d06-4e7d-8e56-c3380315572a
96964c09-3eb8-4b58-9841-18e7ea7daf19	upn	openid-connect	oidc-usermodel-attribute-mapper	\N	8082d742-f8ee-4d1d-ac3c-fa63d635e32e
18bf00f2-765b-42cb-8f45-3f280d399cca	groups	openid-connect	oidc-usermodel-realm-role-mapper	\N	8082d742-f8ee-4d1d-ac3c-fa63d635e32e
776bbb44-f890-4c6a-ab2f-8ea6ee3a37ec	acr loa level	openid-connect	oidc-acr-mapper	\N	39c0ec50-1107-4746-8759-4b018c09df23
5177f42a-18c8-48c0-9161-60ed469dae04	locale	openid-connect	oidc-usermodel-attribute-mapper	8681f4ef-83de-45a1-9e5c-af37cee82f47	\N
708b8baa-e676-45ce-b5b6-3789b21a8443	auth_time	openid-connect	oidc-usersessionmodel-note-mapper	\N	62a32603-f77c-4540-a6dc-d9730b2440a8
1b186af4-4ef5-4d6a-9ec3-aa18e3ff7b53	sub	openid-connect	oidc-sub-mapper	\N	62a32603-f77c-4540-a6dc-d9730b2440a8
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	auth_time	openid-connect	oidc-usersessionmodel-note-mapper	\N	8e31c01a-d92c-4e8f-bf27-2cb76b48b697
57ddee2f-a260-4733-83a4-bc38d10563c6	sub	openid-connect	oidc-sub-mapper	\N	8e31c01a-d92c-4e8f-bf27-2cb76b48b697
\.


--
-- Data for Name: protocol_mapper_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.protocol_mapper_config (protocol_mapper_id, value, name) FROM stdin;
51422092-d9fe-433b-a65f-5c9e12be8cee	true	introspection.token.claim
51422092-d9fe-433b-a65f-5c9e12be8cee	true	userinfo.token.claim
51422092-d9fe-433b-a65f-5c9e12be8cee	locale	user.attribute
51422092-d9fe-433b-a65f-5c9e12be8cee	true	id.token.claim
51422092-d9fe-433b-a65f-5c9e12be8cee	true	access.token.claim
51422092-d9fe-433b-a65f-5c9e12be8cee	locale	claim.name
51422092-d9fe-433b-a65f-5c9e12be8cee	String	jsonType.label
a0a8741c-ad38-4198-bb65-b687f6417374	false	single
a0a8741c-ad38-4198-bb65-b687f6417374	Basic	attribute.nameformat
a0a8741c-ad38-4198-bb65-b687f6417374	Role	attribute.name
010639fd-ef62-474b-aaf8-bbdd25f4c926	true	introspection.token.claim
010639fd-ef62-474b-aaf8-bbdd25f4c926	true	userinfo.token.claim
010639fd-ef62-474b-aaf8-bbdd25f4c926	zoneinfo	user.attribute
010639fd-ef62-474b-aaf8-bbdd25f4c926	true	id.token.claim
010639fd-ef62-474b-aaf8-bbdd25f4c926	true	access.token.claim
010639fd-ef62-474b-aaf8-bbdd25f4c926	zoneinfo	claim.name
010639fd-ef62-474b-aaf8-bbdd25f4c926	String	jsonType.label
1ef848a1-13db-480f-8e38-8539a3935c3f	true	introspection.token.claim
1ef848a1-13db-480f-8e38-8539a3935c3f	true	userinfo.token.claim
1ef848a1-13db-480f-8e38-8539a3935c3f	username	user.attribute
1ef848a1-13db-480f-8e38-8539a3935c3f	true	id.token.claim
1ef848a1-13db-480f-8e38-8539a3935c3f	true	access.token.claim
1ef848a1-13db-480f-8e38-8539a3935c3f	preferred_username	claim.name
1ef848a1-13db-480f-8e38-8539a3935c3f	String	jsonType.label
361e5665-37b2-46c6-8205-0366c6fc2e67	true	introspection.token.claim
361e5665-37b2-46c6-8205-0366c6fc2e67	true	userinfo.token.claim
361e5665-37b2-46c6-8205-0366c6fc2e67	firstName	user.attribute
361e5665-37b2-46c6-8205-0366c6fc2e67	true	id.token.claim
361e5665-37b2-46c6-8205-0366c6fc2e67	true	access.token.claim
361e5665-37b2-46c6-8205-0366c6fc2e67	given_name	claim.name
361e5665-37b2-46c6-8205-0366c6fc2e67	String	jsonType.label
52af7ad9-947f-4cd0-acea-74ad2bba1548	true	introspection.token.claim
52af7ad9-947f-4cd0-acea-74ad2bba1548	true	userinfo.token.claim
52af7ad9-947f-4cd0-acea-74ad2bba1548	nickname	user.attribute
52af7ad9-947f-4cd0-acea-74ad2bba1548	true	id.token.claim
52af7ad9-947f-4cd0-acea-74ad2bba1548	true	access.token.claim
52af7ad9-947f-4cd0-acea-74ad2bba1548	nickname	claim.name
52af7ad9-947f-4cd0-acea-74ad2bba1548	String	jsonType.label
64ba3810-5ef8-49ec-a651-def4b4e6662a	true	introspection.token.claim
64ba3810-5ef8-49ec-a651-def4b4e6662a	true	userinfo.token.claim
64ba3810-5ef8-49ec-a651-def4b4e6662a	lastName	user.attribute
64ba3810-5ef8-49ec-a651-def4b4e6662a	true	id.token.claim
64ba3810-5ef8-49ec-a651-def4b4e6662a	true	access.token.claim
64ba3810-5ef8-49ec-a651-def4b4e6662a	family_name	claim.name
64ba3810-5ef8-49ec-a651-def4b4e6662a	String	jsonType.label
799c6058-d879-4f94-a04e-6cfd63951146	true	introspection.token.claim
799c6058-d879-4f94-a04e-6cfd63951146	true	userinfo.token.claim
799c6058-d879-4f94-a04e-6cfd63951146	website	user.attribute
799c6058-d879-4f94-a04e-6cfd63951146	true	id.token.claim
799c6058-d879-4f94-a04e-6cfd63951146	true	access.token.claim
799c6058-d879-4f94-a04e-6cfd63951146	website	claim.name
799c6058-d879-4f94-a04e-6cfd63951146	String	jsonType.label
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	true	introspection.token.claim
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	true	userinfo.token.claim
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	updatedAt	user.attribute
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	true	id.token.claim
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	true	access.token.claim
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	updated_at	claim.name
89c487bc-2e4d-4d4a-9156-6adaf08e85ed	long	jsonType.label
9024bcd0-2249-4549-90d6-333fdcb9fa9e	true	introspection.token.claim
9024bcd0-2249-4549-90d6-333fdcb9fa9e	true	userinfo.token.claim
9024bcd0-2249-4549-90d6-333fdcb9fa9e	locale	user.attribute
9024bcd0-2249-4549-90d6-333fdcb9fa9e	true	id.token.claim
9024bcd0-2249-4549-90d6-333fdcb9fa9e	true	access.token.claim
9024bcd0-2249-4549-90d6-333fdcb9fa9e	locale	claim.name
9024bcd0-2249-4549-90d6-333fdcb9fa9e	String	jsonType.label
92f3b6f0-f487-48f5-8be0-99d8f3aee976	true	introspection.token.claim
92f3b6f0-f487-48f5-8be0-99d8f3aee976	true	userinfo.token.claim
92f3b6f0-f487-48f5-8be0-99d8f3aee976	birthdate	user.attribute
92f3b6f0-f487-48f5-8be0-99d8f3aee976	true	id.token.claim
92f3b6f0-f487-48f5-8be0-99d8f3aee976	true	access.token.claim
92f3b6f0-f487-48f5-8be0-99d8f3aee976	birthdate	claim.name
92f3b6f0-f487-48f5-8be0-99d8f3aee976	String	jsonType.label
976ba3cc-31f4-44ff-9e5c-5792b29e182e	true	introspection.token.claim
976ba3cc-31f4-44ff-9e5c-5792b29e182e	true	userinfo.token.claim
976ba3cc-31f4-44ff-9e5c-5792b29e182e	gender	user.attribute
976ba3cc-31f4-44ff-9e5c-5792b29e182e	true	id.token.claim
976ba3cc-31f4-44ff-9e5c-5792b29e182e	true	access.token.claim
976ba3cc-31f4-44ff-9e5c-5792b29e182e	gender	claim.name
976ba3cc-31f4-44ff-9e5c-5792b29e182e	String	jsonType.label
a0ab1653-cea9-498c-b20d-198e70790658	true	introspection.token.claim
a0ab1653-cea9-498c-b20d-198e70790658	true	userinfo.token.claim
a0ab1653-cea9-498c-b20d-198e70790658	picture	user.attribute
a0ab1653-cea9-498c-b20d-198e70790658	true	id.token.claim
a0ab1653-cea9-498c-b20d-198e70790658	true	access.token.claim
a0ab1653-cea9-498c-b20d-198e70790658	picture	claim.name
a0ab1653-cea9-498c-b20d-198e70790658	String	jsonType.label
e63cd6c5-b940-457f-b1f9-9953f14d4e64	true	introspection.token.claim
e63cd6c5-b940-457f-b1f9-9953f14d4e64	true	userinfo.token.claim
e63cd6c5-b940-457f-b1f9-9953f14d4e64	true	id.token.claim
e63cd6c5-b940-457f-b1f9-9953f14d4e64	true	access.token.claim
e8c5550f-d44f-4813-9b61-c1856eaa22c8	true	introspection.token.claim
e8c5550f-d44f-4813-9b61-c1856eaa22c8	true	userinfo.token.claim
e8c5550f-d44f-4813-9b61-c1856eaa22c8	middleName	user.attribute
e8c5550f-d44f-4813-9b61-c1856eaa22c8	true	id.token.claim
e8c5550f-d44f-4813-9b61-c1856eaa22c8	true	access.token.claim
e8c5550f-d44f-4813-9b61-c1856eaa22c8	middle_name	claim.name
e8c5550f-d44f-4813-9b61-c1856eaa22c8	String	jsonType.label
f9fc2b93-78eb-431c-86ea-a7810b0aa468	true	introspection.token.claim
f9fc2b93-78eb-431c-86ea-a7810b0aa468	true	userinfo.token.claim
f9fc2b93-78eb-431c-86ea-a7810b0aa468	profile	user.attribute
f9fc2b93-78eb-431c-86ea-a7810b0aa468	true	id.token.claim
f9fc2b93-78eb-431c-86ea-a7810b0aa468	true	access.token.claim
f9fc2b93-78eb-431c-86ea-a7810b0aa468	profile	claim.name
f9fc2b93-78eb-431c-86ea-a7810b0aa468	String	jsonType.label
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	true	introspection.token.claim
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	true	userinfo.token.claim
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	email	user.attribute
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	true	id.token.claim
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	true	access.token.claim
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	email	claim.name
4a4bb9d3-a909-4ee5-99f6-7c1cdacc2f3e	String	jsonType.label
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	true	introspection.token.claim
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	true	userinfo.token.claim
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	emailVerified	user.attribute
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	true	id.token.claim
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	true	access.token.claim
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	email_verified	claim.name
7740e1c0-7aba-4940-b7d0-c103dd5a5e63	boolean	jsonType.label
e077ea63-16ed-4808-ac96-62faad86495e	formatted	user.attribute.formatted
e077ea63-16ed-4808-ac96-62faad86495e	country	user.attribute.country
e077ea63-16ed-4808-ac96-62faad86495e	true	introspection.token.claim
e077ea63-16ed-4808-ac96-62faad86495e	postal_code	user.attribute.postal_code
e077ea63-16ed-4808-ac96-62faad86495e	true	userinfo.token.claim
e077ea63-16ed-4808-ac96-62faad86495e	street	user.attribute.street
e077ea63-16ed-4808-ac96-62faad86495e	true	id.token.claim
e077ea63-16ed-4808-ac96-62faad86495e	region	user.attribute.region
e077ea63-16ed-4808-ac96-62faad86495e	true	access.token.claim
e077ea63-16ed-4808-ac96-62faad86495e	locality	user.attribute.locality
02798036-66de-47c5-826f-dd01ee695210	true	introspection.token.claim
02798036-66de-47c5-826f-dd01ee695210	true	userinfo.token.claim
02798036-66de-47c5-826f-dd01ee695210	phoneNumberVerified	user.attribute
02798036-66de-47c5-826f-dd01ee695210	true	id.token.claim
02798036-66de-47c5-826f-dd01ee695210	true	access.token.claim
02798036-66de-47c5-826f-dd01ee695210	phone_number_verified	claim.name
02798036-66de-47c5-826f-dd01ee695210	boolean	jsonType.label
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	true	introspection.token.claim
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	true	userinfo.token.claim
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	phoneNumber	user.attribute
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	true	id.token.claim
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	true	access.token.claim
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	phone_number	claim.name
6ba9f42a-7bb5-4c4a-85ec-7297c60279f1	String	jsonType.label
343a434b-09fb-4f3a-b00c-8dd693ef4d40	true	introspection.token.claim
343a434b-09fb-4f3a-b00c-8dd693ef4d40	true	multivalued
343a434b-09fb-4f3a-b00c-8dd693ef4d40	foo	user.attribute
343a434b-09fb-4f3a-b00c-8dd693ef4d40	true	access.token.claim
343a434b-09fb-4f3a-b00c-8dd693ef4d40	resource_access.${client_id}.roles	claim.name
343a434b-09fb-4f3a-b00c-8dd693ef4d40	String	jsonType.label
d5d499a1-d913-4292-96fc-ac1568bf51af	true	introspection.token.claim
d5d499a1-d913-4292-96fc-ac1568bf51af	true	access.token.claim
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	true	introspection.token.claim
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	true	multivalued
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	foo	user.attribute
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	true	access.token.claim
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	realm_access.roles	claim.name
ee42ccde-e7b4-4bb0-b792-50dffe34d43a	String	jsonType.label
fd5307f0-983e-4c45-8e40-9664cf8dd81b	true	introspection.token.claim
fd5307f0-983e-4c45-8e40-9664cf8dd81b	true	access.token.claim
37c78e50-f118-440b-aae2-5172694cc90d	true	introspection.token.claim
37c78e50-f118-440b-aae2-5172694cc90d	true	multivalued
37c78e50-f118-440b-aae2-5172694cc90d	foo	user.attribute
37c78e50-f118-440b-aae2-5172694cc90d	true	id.token.claim
37c78e50-f118-440b-aae2-5172694cc90d	true	access.token.claim
37c78e50-f118-440b-aae2-5172694cc90d	groups	claim.name
37c78e50-f118-440b-aae2-5172694cc90d	String	jsonType.label
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	true	introspection.token.claim
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	true	userinfo.token.claim
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	username	user.attribute
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	true	id.token.claim
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	true	access.token.claim
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	upn	claim.name
b7d54af0-27dd-4e4b-b6b1-d6e51882af84	String	jsonType.label
7e3f5d67-bb6b-49d2-97ce-b892caba013c	true	introspection.token.claim
7e3f5d67-bb6b-49d2-97ce-b892caba013c	true	id.token.claim
7e3f5d67-bb6b-49d2-97ce-b892caba013c	true	access.token.claim
37b9dd00-d819-41fc-a696-61309929e1f7	false	single
37b9dd00-d819-41fc-a696-61309929e1f7	Basic	attribute.nameformat
37b9dd00-d819-41fc-a696-61309929e1f7	Role	attribute.name
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	true	introspection.token.claim
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	true	userinfo.token.claim
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	middleName	user.attribute
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	true	id.token.claim
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	true	access.token.claim
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	middle_name	claim.name
1ca29f93-0d55-4283-851f-6ccfeddb7e1f	String	jsonType.label
2d03e339-cf02-4f22-b7a5-8702767a2718	true	introspection.token.claim
2d03e339-cf02-4f22-b7a5-8702767a2718	true	userinfo.token.claim
2d03e339-cf02-4f22-b7a5-8702767a2718	updatedAt	user.attribute
2d03e339-cf02-4f22-b7a5-8702767a2718	true	id.token.claim
2d03e339-cf02-4f22-b7a5-8702767a2718	true	access.token.claim
2d03e339-cf02-4f22-b7a5-8702767a2718	updated_at	claim.name
2d03e339-cf02-4f22-b7a5-8702767a2718	long	jsonType.label
30728699-6ff3-4767-a7e9-d423fe6afe46	true	introspection.token.claim
30728699-6ff3-4767-a7e9-d423fe6afe46	true	userinfo.token.claim
30728699-6ff3-4767-a7e9-d423fe6afe46	nickname	user.attribute
30728699-6ff3-4767-a7e9-d423fe6afe46	true	id.token.claim
30728699-6ff3-4767-a7e9-d423fe6afe46	true	access.token.claim
30728699-6ff3-4767-a7e9-d423fe6afe46	nickname	claim.name
30728699-6ff3-4767-a7e9-d423fe6afe46	String	jsonType.label
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	true	introspection.token.claim
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	true	userinfo.token.claim
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	lastName	user.attribute
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	true	id.token.claim
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	true	access.token.claim
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	family_name	claim.name
38da9dd2-11c0-411e-aaaa-6f3e56efdc54	String	jsonType.label
3b7e1fa2-b364-4e38-8df6-74f0538d485f	true	introspection.token.claim
3b7e1fa2-b364-4e38-8df6-74f0538d485f	true	userinfo.token.claim
3b7e1fa2-b364-4e38-8df6-74f0538d485f	firstName	user.attribute
3b7e1fa2-b364-4e38-8df6-74f0538d485f	true	id.token.claim
3b7e1fa2-b364-4e38-8df6-74f0538d485f	true	access.token.claim
3b7e1fa2-b364-4e38-8df6-74f0538d485f	given_name	claim.name
3b7e1fa2-b364-4e38-8df6-74f0538d485f	String	jsonType.label
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	true	introspection.token.claim
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	true	userinfo.token.claim
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	zoneinfo	user.attribute
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	true	id.token.claim
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	true	access.token.claim
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	zoneinfo	claim.name
47441ec2-6606-4ff0-9a9b-ec3abf8d85c8	String	jsonType.label
55d5d8a9-08dd-4261-ab7a-5ef81833103a	true	introspection.token.claim
55d5d8a9-08dd-4261-ab7a-5ef81833103a	true	userinfo.token.claim
55d5d8a9-08dd-4261-ab7a-5ef81833103a	locale	user.attribute
55d5d8a9-08dd-4261-ab7a-5ef81833103a	true	id.token.claim
55d5d8a9-08dd-4261-ab7a-5ef81833103a	true	access.token.claim
55d5d8a9-08dd-4261-ab7a-5ef81833103a	locale	claim.name
55d5d8a9-08dd-4261-ab7a-5ef81833103a	String	jsonType.label
69c1165d-b26c-49bb-80ac-da8462564ada	true	introspection.token.claim
69c1165d-b26c-49bb-80ac-da8462564ada	true	userinfo.token.claim
69c1165d-b26c-49bb-80ac-da8462564ada	picture	user.attribute
69c1165d-b26c-49bb-80ac-da8462564ada	true	id.token.claim
69c1165d-b26c-49bb-80ac-da8462564ada	true	access.token.claim
69c1165d-b26c-49bb-80ac-da8462564ada	picture	claim.name
69c1165d-b26c-49bb-80ac-da8462564ada	String	jsonType.label
84564d55-4e46-4f15-898b-d357f1ac50fa	true	introspection.token.claim
84564d55-4e46-4f15-898b-d357f1ac50fa	true	userinfo.token.claim
84564d55-4e46-4f15-898b-d357f1ac50fa	gender	user.attribute
84564d55-4e46-4f15-898b-d357f1ac50fa	true	id.token.claim
84564d55-4e46-4f15-898b-d357f1ac50fa	true	access.token.claim
84564d55-4e46-4f15-898b-d357f1ac50fa	gender	claim.name
84564d55-4e46-4f15-898b-d357f1ac50fa	String	jsonType.label
8710d886-5963-44c1-a6d7-62a70b1fd1d1	true	introspection.token.claim
8710d886-5963-44c1-a6d7-62a70b1fd1d1	true	userinfo.token.claim
8710d886-5963-44c1-a6d7-62a70b1fd1d1	website	user.attribute
8710d886-5963-44c1-a6d7-62a70b1fd1d1	true	id.token.claim
8710d886-5963-44c1-a6d7-62a70b1fd1d1	true	access.token.claim
8710d886-5963-44c1-a6d7-62a70b1fd1d1	website	claim.name
8710d886-5963-44c1-a6d7-62a70b1fd1d1	String	jsonType.label
a3039441-6a7f-4265-a63a-b256000bdf96	true	introspection.token.claim
a3039441-6a7f-4265-a63a-b256000bdf96	true	userinfo.token.claim
a3039441-6a7f-4265-a63a-b256000bdf96	profile	user.attribute
a3039441-6a7f-4265-a63a-b256000bdf96	true	id.token.claim
a3039441-6a7f-4265-a63a-b256000bdf96	true	access.token.claim
a3039441-6a7f-4265-a63a-b256000bdf96	profile	claim.name
a3039441-6a7f-4265-a63a-b256000bdf96	String	jsonType.label
b4e82f31-4a24-4bc9-9511-1ac7e5f5e49a	true	introspection.token.claim
b4e82f31-4a24-4bc9-9511-1ac7e5f5e49a	true	userinfo.token.claim
b4e82f31-4a24-4bc9-9511-1ac7e5f5e49a	true	id.token.claim
b4e82f31-4a24-4bc9-9511-1ac7e5f5e49a	true	access.token.claim
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	true	introspection.token.claim
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	true	userinfo.token.claim
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	username	user.attribute
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	true	id.token.claim
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	true	access.token.claim
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	preferred_username	claim.name
e2c73bb9-1145-4fc5-8ac0-d1849ab8db4d	String	jsonType.label
fe03c124-96f5-418b-ae10-1df7cb2a9f17	true	introspection.token.claim
fe03c124-96f5-418b-ae10-1df7cb2a9f17	true	userinfo.token.claim
fe03c124-96f5-418b-ae10-1df7cb2a9f17	birthdate	user.attribute
fe03c124-96f5-418b-ae10-1df7cb2a9f17	true	id.token.claim
fe03c124-96f5-418b-ae10-1df7cb2a9f17	true	access.token.claim
fe03c124-96f5-418b-ae10-1df7cb2a9f17	birthdate	claim.name
fe03c124-96f5-418b-ae10-1df7cb2a9f17	String	jsonType.label
ad477b98-3936-4a08-b159-53272fd0c31d	true	introspection.token.claim
ad477b98-3936-4a08-b159-53272fd0c31d	true	userinfo.token.claim
ad477b98-3936-4a08-b159-53272fd0c31d	email	user.attribute
ad477b98-3936-4a08-b159-53272fd0c31d	true	id.token.claim
ad477b98-3936-4a08-b159-53272fd0c31d	true	access.token.claim
ad477b98-3936-4a08-b159-53272fd0c31d	email	claim.name
ad477b98-3936-4a08-b159-53272fd0c31d	String	jsonType.label
c1b17726-18fa-4e80-ab90-88a4dd24e239	true	introspection.token.claim
c1b17726-18fa-4e80-ab90-88a4dd24e239	true	userinfo.token.claim
c1b17726-18fa-4e80-ab90-88a4dd24e239	emailVerified	user.attribute
c1b17726-18fa-4e80-ab90-88a4dd24e239	true	id.token.claim
c1b17726-18fa-4e80-ab90-88a4dd24e239	true	access.token.claim
c1b17726-18fa-4e80-ab90-88a4dd24e239	email_verified	claim.name
c1b17726-18fa-4e80-ab90-88a4dd24e239	boolean	jsonType.label
6ebf64a9-1f4c-4077-9602-56f2298176e4	formatted	user.attribute.formatted
6ebf64a9-1f4c-4077-9602-56f2298176e4	country	user.attribute.country
6ebf64a9-1f4c-4077-9602-56f2298176e4	true	introspection.token.claim
6ebf64a9-1f4c-4077-9602-56f2298176e4	postal_code	user.attribute.postal_code
6ebf64a9-1f4c-4077-9602-56f2298176e4	true	userinfo.token.claim
6ebf64a9-1f4c-4077-9602-56f2298176e4	street	user.attribute.street
6ebf64a9-1f4c-4077-9602-56f2298176e4	true	id.token.claim
6ebf64a9-1f4c-4077-9602-56f2298176e4	region	user.attribute.region
6ebf64a9-1f4c-4077-9602-56f2298176e4	true	access.token.claim
6ebf64a9-1f4c-4077-9602-56f2298176e4	locality	user.attribute.locality
eff94194-6057-4c97-aab3-be54b1228b9f	true	introspection.token.claim
eff94194-6057-4c97-aab3-be54b1228b9f	true	userinfo.token.claim
eff94194-6057-4c97-aab3-be54b1228b9f	phoneNumber	user.attribute
eff94194-6057-4c97-aab3-be54b1228b9f	true	id.token.claim
eff94194-6057-4c97-aab3-be54b1228b9f	true	access.token.claim
eff94194-6057-4c97-aab3-be54b1228b9f	phone_number	claim.name
eff94194-6057-4c97-aab3-be54b1228b9f	String	jsonType.label
fc492e89-b529-4bd9-beca-27319a3cdf9e	true	introspection.token.claim
fc492e89-b529-4bd9-beca-27319a3cdf9e	true	userinfo.token.claim
fc492e89-b529-4bd9-beca-27319a3cdf9e	phoneNumberVerified	user.attribute
fc492e89-b529-4bd9-beca-27319a3cdf9e	true	id.token.claim
fc492e89-b529-4bd9-beca-27319a3cdf9e	true	access.token.claim
fc492e89-b529-4bd9-beca-27319a3cdf9e	phone_number_verified	claim.name
fc492e89-b529-4bd9-beca-27319a3cdf9e	boolean	jsonType.label
2386f15b-54d6-43e2-938c-15a73191cbae	true	introspection.token.claim
2386f15b-54d6-43e2-938c-15a73191cbae	true	access.token.claim
cdd83d36-6656-425c-824c-bab6827ab9d4	true	introspection.token.claim
cdd83d36-6656-425c-824c-bab6827ab9d4	true	multivalued
cdd83d36-6656-425c-824c-bab6827ab9d4	foo	user.attribute
cdd83d36-6656-425c-824c-bab6827ab9d4	true	access.token.claim
cdd83d36-6656-425c-824c-bab6827ab9d4	resource_access.${client_id}.roles	claim.name
cdd83d36-6656-425c-824c-bab6827ab9d4	String	jsonType.label
d246cf79-6f51-4040-9dc5-81c8852d6d86	true	introspection.token.claim
d246cf79-6f51-4040-9dc5-81c8852d6d86	true	multivalued
d246cf79-6f51-4040-9dc5-81c8852d6d86	foo	user.attribute
d246cf79-6f51-4040-9dc5-81c8852d6d86	true	access.token.claim
d246cf79-6f51-4040-9dc5-81c8852d6d86	realm_access.roles	claim.name
d246cf79-6f51-4040-9dc5-81c8852d6d86	String	jsonType.label
38b2797b-dbeb-4a12-8255-c359aa233f6e	true	introspection.token.claim
38b2797b-dbeb-4a12-8255-c359aa233f6e	true	access.token.claim
18bf00f2-765b-42cb-8f45-3f280d399cca	true	introspection.token.claim
18bf00f2-765b-42cb-8f45-3f280d399cca	true	multivalued
18bf00f2-765b-42cb-8f45-3f280d399cca	foo	user.attribute
18bf00f2-765b-42cb-8f45-3f280d399cca	true	id.token.claim
18bf00f2-765b-42cb-8f45-3f280d399cca	true	access.token.claim
18bf00f2-765b-42cb-8f45-3f280d399cca	groups	claim.name
18bf00f2-765b-42cb-8f45-3f280d399cca	String	jsonType.label
96964c09-3eb8-4b58-9841-18e7ea7daf19	true	introspection.token.claim
96964c09-3eb8-4b58-9841-18e7ea7daf19	true	userinfo.token.claim
96964c09-3eb8-4b58-9841-18e7ea7daf19	username	user.attribute
96964c09-3eb8-4b58-9841-18e7ea7daf19	true	id.token.claim
96964c09-3eb8-4b58-9841-18e7ea7daf19	true	access.token.claim
96964c09-3eb8-4b58-9841-18e7ea7daf19	upn	claim.name
96964c09-3eb8-4b58-9841-18e7ea7daf19	String	jsonType.label
776bbb44-f890-4c6a-ab2f-8ea6ee3a37ec	true	introspection.token.claim
776bbb44-f890-4c6a-ab2f-8ea6ee3a37ec	true	id.token.claim
776bbb44-f890-4c6a-ab2f-8ea6ee3a37ec	true	access.token.claim
5177f42a-18c8-48c0-9161-60ed469dae04	true	introspection.token.claim
5177f42a-18c8-48c0-9161-60ed469dae04	true	userinfo.token.claim
5177f42a-18c8-48c0-9161-60ed469dae04	locale	user.attribute
5177f42a-18c8-48c0-9161-60ed469dae04	true	id.token.claim
5177f42a-18c8-48c0-9161-60ed469dae04	true	access.token.claim
5177f42a-18c8-48c0-9161-60ed469dae04	locale	claim.name
5177f42a-18c8-48c0-9161-60ed469dae04	String	jsonType.label
1b186af4-4ef5-4d6a-9ec3-aa18e3ff7b53	true	introspection.token.claim
1b186af4-4ef5-4d6a-9ec3-aa18e3ff7b53	true	access.token.claim
708b8baa-e676-45ce-b5b6-3789b21a8443	AUTH_TIME	user.session.note
708b8baa-e676-45ce-b5b6-3789b21a8443	true	introspection.token.claim
708b8baa-e676-45ce-b5b6-3789b21a8443	true	id.token.claim
708b8baa-e676-45ce-b5b6-3789b21a8443	true	access.token.claim
708b8baa-e676-45ce-b5b6-3789b21a8443	auth_time	claim.name
708b8baa-e676-45ce-b5b6-3789b21a8443	long	jsonType.label
57ddee2f-a260-4733-83a4-bc38d10563c6	true	introspection.token.claim
57ddee2f-a260-4733-83a4-bc38d10563c6	true	access.token.claim
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	AUTH_TIME	user.session.note
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	true	introspection.token.claim
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	true	id.token.claim
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	true	access.token.claim
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	auth_time	claim.name
9c27d139-3ee8-45c6-999e-5ba52bce6aaf	long	jsonType.label
\.


--
-- Data for Name: realm; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm (id, access_code_lifespan, user_action_lifespan, access_token_lifespan, account_theme, admin_theme, email_theme, enabled, events_enabled, events_expiration, login_theme, name, not_before, password_policy, registration_allowed, remember_me, reset_password_allowed, social, ssl_required, sso_idle_timeout, sso_max_lifespan, update_profile_on_soc_login, verify_email, master_admin_client, login_lifespan, internationalization_enabled, default_locale, reg_email_as_username, admin_events_enabled, admin_events_details_enabled, edit_username_allowed, otp_policy_counter, otp_policy_window, otp_policy_period, otp_policy_digits, otp_policy_alg, otp_policy_type, browser_flow, registration_flow, direct_grant_flow, reset_credentials_flow, client_auth_flow, offline_session_idle_timeout, revoke_refresh_token, access_token_life_implicit, login_with_email_allowed, duplicate_emails_allowed, docker_auth_flow, refresh_token_max_reuse, allow_user_managed_access, sso_max_lifespan_remember_me, sso_idle_timeout_remember_me, default_role) FROM stdin;
e3151691-3228-4aa4-9232-14a3aea0fa15	60	300	60	\N	\N	\N	t	f	0	\N	master	0	\N	f	f	f	f	EXTERNAL	1800	36000	f	f	edb8f59e-09f7-478e-b587-5da906e30d62	1800	f	\N	f	f	f	f	0	1	30	6	HmacSHA1	totp	ba433f28-cc50-4606-9c4c-9e8a5b2524ca	c4bb1792-27b7-4c4f-8cc0-2e5a95ff5c50	1487ea24-9f93-4577-9c40-bb296de70e72	1f518cbb-4470-45c9-b588-066f435819a2	163bad5b-356b-4514-8a35-2520dbf53c78	2592000	f	900	t	f	343c7bd5-d262-48d8-8342-656c270af590	0	f	0	0	df83d39e-14ec-4561-8362-c24cbad0cfa8
2044e284-f44b-4504-a5fc-0c57fb95ecf1	60	300	300	\N	\N	\N	t	f	0	\N	retail	0	\N	f	f	f	f	EXTERNAL	1800	36000	f	f	59a2e61d-a7b3-40f5-bfce-b61e15ee3c87	1800	f	\N	f	f	f	f	0	1	30	6	HmacSHA1	totp	462840fe-e343-4ae2-b8ca-d9acd002901a	2c83305a-3849-4904-ad13-33d42c565937	f5a446bc-b624-4eb8-bfcd-dfaded2df49f	c02a086e-9d96-41a6-9f8d-67281bec427a	220828d6-c10a-424f-bb01-63389b1a8e51	2592000	f	900	t	f	e602c710-ec8c-4ccb-9378-ad4f7d98446d	0	f	0	0	9115193e-55f5-4d2f-a2b6-aed46cdafd4c
\.


--
-- Data for Name: realm_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_attribute (name, realm_id, value) FROM stdin;
_browser_header.contentSecurityPolicyReportOnly	e3151691-3228-4aa4-9232-14a3aea0fa15	
_browser_header.xContentTypeOptions	e3151691-3228-4aa4-9232-14a3aea0fa15	nosniff
_browser_header.referrerPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	no-referrer
_browser_header.xRobotsTag	e3151691-3228-4aa4-9232-14a3aea0fa15	none
_browser_header.xFrameOptions	e3151691-3228-4aa4-9232-14a3aea0fa15	SAMEORIGIN
_browser_header.contentSecurityPolicy	e3151691-3228-4aa4-9232-14a3aea0fa15	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	e3151691-3228-4aa4-9232-14a3aea0fa15	1; mode=block
_browser_header.strictTransportSecurity	e3151691-3228-4aa4-9232-14a3aea0fa15	max-age=31536000; includeSubDomains
bruteForceProtected	e3151691-3228-4aa4-9232-14a3aea0fa15	false
permanentLockout	e3151691-3228-4aa4-9232-14a3aea0fa15	false
maxFailureWaitSeconds	e3151691-3228-4aa4-9232-14a3aea0fa15	900
minimumQuickLoginWaitSeconds	e3151691-3228-4aa4-9232-14a3aea0fa15	60
waitIncrementSeconds	e3151691-3228-4aa4-9232-14a3aea0fa15	60
quickLoginCheckMilliSeconds	e3151691-3228-4aa4-9232-14a3aea0fa15	1000
maxDeltaTimeSeconds	e3151691-3228-4aa4-9232-14a3aea0fa15	43200
failureFactor	e3151691-3228-4aa4-9232-14a3aea0fa15	30
realmReusableOtpCode	e3151691-3228-4aa4-9232-14a3aea0fa15	false
displayName	e3151691-3228-4aa4-9232-14a3aea0fa15	Keycloak
displayNameHtml	e3151691-3228-4aa4-9232-14a3aea0fa15	<div class="kc-logo-text"><span>Keycloak</span></div>
defaultSignatureAlgorithm	e3151691-3228-4aa4-9232-14a3aea0fa15	RS256
offlineSessionMaxLifespanEnabled	e3151691-3228-4aa4-9232-14a3aea0fa15	false
offlineSessionMaxLifespan	e3151691-3228-4aa4-9232-14a3aea0fa15	5184000
_browser_header.contentSecurityPolicyReportOnly	2044e284-f44b-4504-a5fc-0c57fb95ecf1	
_browser_header.xContentTypeOptions	2044e284-f44b-4504-a5fc-0c57fb95ecf1	nosniff
_browser_header.referrerPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	no-referrer
_browser_header.xRobotsTag	2044e284-f44b-4504-a5fc-0c57fb95ecf1	none
_browser_header.xFrameOptions	2044e284-f44b-4504-a5fc-0c57fb95ecf1	SAMEORIGIN
_browser_header.contentSecurityPolicy	2044e284-f44b-4504-a5fc-0c57fb95ecf1	frame-src 'self'; frame-ancestors 'self'; object-src 'none';
_browser_header.xXSSProtection	2044e284-f44b-4504-a5fc-0c57fb95ecf1	1; mode=block
_browser_header.strictTransportSecurity	2044e284-f44b-4504-a5fc-0c57fb95ecf1	max-age=31536000; includeSubDomains
bruteForceProtected	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
permanentLockout	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
maxFailureWaitSeconds	2044e284-f44b-4504-a5fc-0c57fb95ecf1	900
minimumQuickLoginWaitSeconds	2044e284-f44b-4504-a5fc-0c57fb95ecf1	60
waitIncrementSeconds	2044e284-f44b-4504-a5fc-0c57fb95ecf1	60
quickLoginCheckMilliSeconds	2044e284-f44b-4504-a5fc-0c57fb95ecf1	1000
maxDeltaTimeSeconds	2044e284-f44b-4504-a5fc-0c57fb95ecf1	43200
failureFactor	2044e284-f44b-4504-a5fc-0c57fb95ecf1	30
realmReusableOtpCode	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
defaultSignatureAlgorithm	2044e284-f44b-4504-a5fc-0c57fb95ecf1	RS256
offlineSessionMaxLifespanEnabled	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
offlineSessionMaxLifespan	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5184000
actionTokenGeneratedByAdminLifespan	2044e284-f44b-4504-a5fc-0c57fb95ecf1	43200
actionTokenGeneratedByUserLifespan	2044e284-f44b-4504-a5fc-0c57fb95ecf1	300
oauth2DeviceCodeLifespan	2044e284-f44b-4504-a5fc-0c57fb95ecf1	600
oauth2DevicePollingInterval	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5
webAuthnPolicyRpEntityName	2044e284-f44b-4504-a5fc-0c57fb95ecf1	keycloak
webAuthnPolicySignatureAlgorithms	2044e284-f44b-4504-a5fc-0c57fb95ecf1	ES256
webAuthnPolicyRpId	2044e284-f44b-4504-a5fc-0c57fb95ecf1	
webAuthnPolicyAttestationConveyancePreference	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyAuthenticatorAttachment	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyRequireResidentKey	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyUserVerificationRequirement	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyCreateTimeout	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0
webAuthnPolicyAvoidSameAuthenticatorRegister	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
webAuthnPolicyRpEntityNamePasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	keycloak
webAuthnPolicySignatureAlgorithmsPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	ES256
webAuthnPolicyRpIdPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	
webAuthnPolicyAttestationConveyancePreferencePasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyAuthenticatorAttachmentPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyRequireResidentKeyPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyUserVerificationRequirementPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	not specified
webAuthnPolicyCreateTimeoutPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	0
webAuthnPolicyAvoidSameAuthenticatorRegisterPasswordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	false
cibaBackchannelTokenDeliveryMode	2044e284-f44b-4504-a5fc-0c57fb95ecf1	poll
cibaExpiresIn	2044e284-f44b-4504-a5fc-0c57fb95ecf1	120
cibaInterval	2044e284-f44b-4504-a5fc-0c57fb95ecf1	5
cibaAuthRequestedUserHint	2044e284-f44b-4504-a5fc-0c57fb95ecf1	login_hint
parRequestUriLifespan	2044e284-f44b-4504-a5fc-0c57fb95ecf1	60
firstBrokerLoginFlowId	e3151691-3228-4aa4-9232-14a3aea0fa15	9980d6fc-5e50-40a6-9869-8a06c4d010a8
firstBrokerLoginFlowId	2044e284-f44b-4504-a5fc-0c57fb95ecf1	e214eae0-91c6-4e7d-b5de-309fca0f2195
\.


--
-- Data for Name: realm_default_groups; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_default_groups (realm_id, group_id) FROM stdin;
\.


--
-- Data for Name: realm_enabled_event_types; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_enabled_event_types (realm_id, value) FROM stdin;
\.


--
-- Data for Name: realm_events_listeners; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_events_listeners (realm_id, value) FROM stdin;
e3151691-3228-4aa4-9232-14a3aea0fa15	jboss-logging
2044e284-f44b-4504-a5fc-0c57fb95ecf1	jboss-logging
\.


--
-- Data for Name: realm_localizations; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_localizations (realm_id, locale, texts) FROM stdin;
\.


--
-- Data for Name: realm_required_credential; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_required_credential (type, form_label, input, secret, realm_id) FROM stdin;
password	password	t	t	e3151691-3228-4aa4-9232-14a3aea0fa15
password	password	t	t	2044e284-f44b-4504-a5fc-0c57fb95ecf1
\.


--
-- Data for Name: realm_smtp_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_smtp_config (realm_id, value, name) FROM stdin;
\.


--
-- Data for Name: realm_supported_locales; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.realm_supported_locales (realm_id, value) FROM stdin;
\.


--
-- Data for Name: redirect_uris; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.redirect_uris (client_id, value) FROM stdin;
2785c1fa-f1c0-49a8-bede-338fd3cdbdbb	/realms/master/account/*
e6e21d37-0f12-436a-9270-a9e852e60eb0	/realms/master/account/*
c2048c7d-dfbf-459c-a021-6f991ec1048d	/admin/master/console/*
cbd8d6a4-4910-4b39-b666-f9ccd939662b	/realms/retail/account/*
3901e0ab-0ee9-4e21-99b7-35226b768d65	/realms/retail/account/*
8681f4ef-83de-45a1-9e5c-af37cee82f47	/admin/retail/console/*
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	/*
\.


--
-- Data for Name: required_action_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.required_action_config (required_action_id, value, name) FROM stdin;
\.


--
-- Data for Name: required_action_provider; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.required_action_provider (id, alias, name, realm_id, enabled, default_action, provider_id, priority) FROM stdin;
0e1a0cdf-1872-4c38-be2b-9e24731e3c0e	VERIFY_EMAIL	Verify Email	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	VERIFY_EMAIL	50
352fa10c-16e8-411a-a757-1540caa7b871	UPDATE_PROFILE	Update Profile	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	UPDATE_PROFILE	40
ea95b2f7-9dae-470d-919e-aa1518b2a5bc	CONFIGURE_TOTP	Configure OTP	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	CONFIGURE_TOTP	10
32d9564e-2ef1-4cc0-8b01-353b64c8cfb2	UPDATE_PASSWORD	Update Password	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	UPDATE_PASSWORD	30
bf6ad838-64f4-4627-ac04-6ff4ad9d8bdd	TERMS_AND_CONDITIONS	Terms and Conditions	e3151691-3228-4aa4-9232-14a3aea0fa15	f	f	TERMS_AND_CONDITIONS	20
9ec3a7c7-f9bf-4f1a-b99a-4d73412d7637	delete_account	Delete Account	e3151691-3228-4aa4-9232-14a3aea0fa15	f	f	delete_account	60
b8d84b2d-e6ff-4945-afe0-acdd5f3cd22f	update_user_locale	Update User Locale	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	update_user_locale	1000
38c8c702-6803-4283-b787-a0bb4c5f5165	webauthn-register	Webauthn Register	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	webauthn-register	70
2d9a045c-c456-4728-9c5c-084d15e4e6eb	webauthn-register-passwordless	Webauthn Register Passwordless	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	webauthn-register-passwordless	80
6092cc05-a688-43ff-94a9-80b250650198	VERIFY_EMAIL	Verify Email	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	VERIFY_EMAIL	50
020ff358-1a42-432f-a0fd-e06c7d035a89	UPDATE_PROFILE	Update Profile	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	UPDATE_PROFILE	40
f4d49e05-17b3-4035-a8d4-33c35db2f3a6	CONFIGURE_TOTP	Configure OTP	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	CONFIGURE_TOTP	10
27c0d0e4-313b-42d1-b28c-e767b695dee3	UPDATE_PASSWORD	Update Password	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	UPDATE_PASSWORD	30
b60dc45a-9f0f-4cdb-b333-e4b63b9f7b2e	TERMS_AND_CONDITIONS	Terms and Conditions	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f	f	TERMS_AND_CONDITIONS	20
cc821fef-9fba-42e8-b0bc-8323b2a2daa7	delete_account	Delete Account	2044e284-f44b-4504-a5fc-0c57fb95ecf1	f	f	delete_account	60
1b1b2fc6-9236-4fd4-ae20-7fdfc10e49e8	update_user_locale	Update User Locale	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	update_user_locale	1000
f185931a-d9ee-4a96-b9cf-ca7a311f1785	webauthn-register	Webauthn Register	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	webauthn-register	70
d86f2267-7718-4e74-9db6-4d8b19f562f6	webauthn-register-passwordless	Webauthn Register Passwordless	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	webauthn-register-passwordless	80
ae8b9914-101f-48ee-b5b6-d8ae2e775e8a	delete_credential	Delete Credential	e3151691-3228-4aa4-9232-14a3aea0fa15	t	f	delete_credential	100
5fa71d50-4367-4d1e-ab02-a45927f2d997	delete_credential	Delete Credential	2044e284-f44b-4504-a5fc-0c57fb95ecf1	t	f	delete_credential	100
\.


--
-- Data for Name: resource_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_attribute (id, name, value, resource_id) FROM stdin;
\.


--
-- Data for Name: resource_policy; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_policy (resource_id, policy_id) FROM stdin;
\.


--
-- Data for Name: resource_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_scope (resource_id, scope_id) FROM stdin;
\.


--
-- Data for Name: resource_server; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_server (id, allow_rs_remote_mgmt, policy_enforce_mode, decision_strategy) FROM stdin;
\.


--
-- Data for Name: resource_server_perm_ticket; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_server_perm_ticket (id, owner, requester, created_timestamp, granted_timestamp, resource_id, scope_id, resource_server_id, policy_id) FROM stdin;
\.


--
-- Data for Name: resource_server_policy; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_server_policy (id, name, description, type, decision_strategy, logic, resource_server_id, owner) FROM stdin;
\.


--
-- Data for Name: resource_server_resource; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_server_resource (id, name, type, icon_uri, owner, resource_server_id, owner_managed_access, display_name) FROM stdin;
\.


--
-- Data for Name: resource_server_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_server_scope (id, name, icon_uri, resource_server_id, display_name) FROM stdin;
\.


--
-- Data for Name: resource_uris; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.resource_uris (resource_id, value) FROM stdin;
\.


--
-- Data for Name: revoked_token; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.revoked_token (id, expire) FROM stdin;
\.


--
-- Data for Name: role_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.role_attribute (id, role_id, name, value) FROM stdin;
\.


--
-- Data for Name: scope_mapping; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.scope_mapping (client_id, role_id) FROM stdin;
e6e21d37-0f12-436a-9270-a9e852e60eb0	1b80bfdc-46cd-4184-b1a6-1f5a90778983
e6e21d37-0f12-436a-9270-a9e852e60eb0	8737aa03-1bc6-4a33-ae03-85f66c09444c
3901e0ab-0ee9-4e21-99b7-35226b768d65	9a4ad5d7-06c6-4e3d-bdc3-d22ddbccd10c
3901e0ab-0ee9-4e21-99b7-35226b768d65	80680193-a722-4e8f-b978-d296cdbd9142
\.


--
-- Data for Name: scope_policy; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.scope_policy (scope_id, policy_id) FROM stdin;
\.


--
-- Data for Name: user_attribute; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_attribute (name, value, user_id, id, long_value_hash, long_value_hash_lower_case, long_value) FROM stdin;
\.


--
-- Data for Name: user_consent; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_consent (id, client_id, user_id, created_date, last_updated_date, client_storage_provider, external_client_id) FROM stdin;
\.


--
-- Data for Name: user_consent_client_scope; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_consent_client_scope (user_consent_id, scope_id) FROM stdin;
\.


--
-- Data for Name: user_entity; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_entity (id, email, email_constraint, email_verified, enabled, federation_link, first_name, last_name, realm_id, username, created_timestamp, service_account_client_link, not_before) FROM stdin;
8c18878f-013e-44ea-bc3f-ecd85b956667	\N	a75f56d1-77e7-4c08-840c-a6597163fd4c	f	t	\N	\N	\N	e3151691-3228-4aa4-9232-14a3aea0fa15	admin	1795577237678	\N	0
52fbe68c-f12a-4f57-9c81-809ffe31be3b	manisha.abdar07@gmail.com	manisha.abdar07@gmail.com	t	t	\N	Manisha	Abdar	2044e284-f44b-4504-a5fc-0c57fb95ecf1	retail-users	1795625737825	\N	0
\.


--
-- Data for Name: user_federation_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_federation_config (user_federation_provider_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_federation_mapper (id, name, federation_provider_id, federation_mapper_type, realm_id) FROM stdin;
\.


--
-- Data for Name: user_federation_mapper_config; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_federation_mapper_config (user_federation_mapper_id, value, name) FROM stdin;
\.


--
-- Data for Name: user_federation_provider; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_federation_provider (id, changed_sync_period, display_name, full_sync_period, last_sync, priority, provider_name, realm_id) FROM stdin;
\.


--
-- Data for Name: user_group_membership; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_group_membership (group_id, user_id, membership_type) FROM stdin;
\.


--
-- Data for Name: user_required_action; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_required_action (user_id, required_action) FROM stdin;
\.


--
-- Data for Name: user_role_mapping; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.user_role_mapping (role_id, user_id) FROM stdin;
df83d39e-14ec-4561-8362-c24cbad0cfa8	8c18878f-013e-44ea-bc3f-ecd85b956667
a003a2cf-cf0c-4048-8fbd-c418b7624249	8c18878f-013e-44ea-bc3f-ecd85b956667
1d5d0084-1568-4729-ba67-0b7c16005d21	8c18878f-013e-44ea-bc3f-ecd85b956667
843c4cc9-587e-4b78-a381-7c2d6d4de761	8c18878f-013e-44ea-bc3f-ecd85b956667
bdd2aa61-4cc6-4fa5-8654-8d2047a11365	8c18878f-013e-44ea-bc3f-ecd85b956667
112b285f-a02c-4041-9e25-f01222967200	8c18878f-013e-44ea-bc3f-ecd85b956667
7efca981-a089-4bdf-a113-b9a1a5f41af1	8c18878f-013e-44ea-bc3f-ecd85b956667
f30366f2-6611-4d69-8202-eff4debd6296	8c18878f-013e-44ea-bc3f-ecd85b956667
9870b1e4-3bef-4604-96f4-e83db5b2749e	8c18878f-013e-44ea-bc3f-ecd85b956667
8d939f1a-0524-46bd-b446-f1b7e78e4d72	8c18878f-013e-44ea-bc3f-ecd85b956667
f8fe1b08-6127-4e36-b93c-9b990080b17a	8c18878f-013e-44ea-bc3f-ecd85b956667
a28a431c-4bad-4c9c-804f-0bdfea596c2d	8c18878f-013e-44ea-bc3f-ecd85b956667
89dc811b-4e96-4301-bc50-2b0d7d503cc2	8c18878f-013e-44ea-bc3f-ecd85b956667
2eeaf3e1-85f3-42a5-9418-00e997844515	8c18878f-013e-44ea-bc3f-ecd85b956667
c5811b4c-fa22-42a6-86c1-f40697947a43	8c18878f-013e-44ea-bc3f-ecd85b956667
cd165409-9012-48fd-91ed-2ea3e743863d	8c18878f-013e-44ea-bc3f-ecd85b956667
f1b40824-3b97-4247-9322-b0c1b3b88dca	8c18878f-013e-44ea-bc3f-ecd85b956667
e9512213-5f7e-45fa-87f0-448e4bec1625	8c18878f-013e-44ea-bc3f-ecd85b956667
fbe110af-b529-4e70-aa2e-4ded98351848	8c18878f-013e-44ea-bc3f-ecd85b956667
9115193e-55f5-4d2f-a2b6-aed46cdafd4c	52fbe68c-f12a-4f57-9c81-809ffe31be3b
\.


--
-- Data for Name: username_login_failure; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.username_login_failure (realm_id, username, failed_login_not_before, last_failure, last_ip_failure, num_failures) FROM stdin;
\.


--
-- Data for Name: web_origins; Type: TABLE DATA; Schema: public; Owner: citizix_user
--

COPY public.web_origins (client_id, value) FROM stdin;
c2048c7d-dfbf-459c-a021-6f991ec1048d	+
8681f4ef-83de-45a1-9e5c-af37cee82f47	+
1fa3d344-2d82-4f8e-b8a4-a8631e8aee66	/*
\.


--
-- Data for Name: flyway_schema_history; Type: TABLE DATA; Schema: user_db; Owner: citizix_user
--

COPY user_db.flyway_schema_history (installed_rank, version, description, type, script, checksum, installed_by, installed_on, execution_time, success) FROM stdin;
0	\N	<< Flyway Schema Creation >>	SCHEMA	"user_db"	\N	citizix_user	2026-11-22 11:45:13.207362	0	t
1	20261122.200	CREATE USER	SQL	V20261122_200__CREATE_USER.sql	1173923282	citizix_user	2026-11-22 11:45:13.255625	16	t
2	20261122.201	INSERT DUMMY DATA	SQL	V20261122_201__INSERT_DUMMY_DATA.sql	2004675608	citizix_user	2026-11-22 11:45:13.311986	17	t
\.


--
-- Data for Name: user_record; Type: TABLE DATA; Schema: user_db; Owner: citizix_user
--

COPY user_db.user_record (user_id, name, age, gender, created_time, updated_time) FROM stdin;
8a97e454-9511-4de2-b805-1ea5d82cc646	Rohit	25	M	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e451-9511-4de2-b805-1ea5d82cc646	Suchait	27	M	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e452-9511-4de2-b805-1ea5d82cc646	Suraj	22	M	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e455-9511-4de2-b805-1ea5d82cc646	Sagar	28	M	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e456-9511-4de2-b805-1ea5d82cc646	Preeti	24	F	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e459-9511-4de2-b805-1ea5d82cc646	Neha	28	F	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
8a97e1154-9511-4de2-b805-1ea5d82cc646	Shruti	25	F	2026-11-22 11:45:13.332843	2026-11-22 11:45:13.332843
\.


--
-- Name: flyway_schema_history flyway_schema_history_pk; Type: CONSTRAINT; Schema: invoice_db; Owner: citizix_user
--

ALTER TABLE ONLY invoice_db.flyway_schema_history
    ADD CONSTRAINT flyway_schema_history_pk PRIMARY KEY (installed_rank);


--
-- Name: invoice invoice_id_pk; Type: CONSTRAINT; Schema: invoice_db; Owner: citizix_user
--

ALTER TABLE ONLY invoice_db.invoice
    ADD CONSTRAINT invoice_id_pk PRIMARY KEY (invoice_id);


--
-- Name: username_login_failure CONSTRAINT_17-2; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.username_login_failure
    ADD CONSTRAINT "CONSTRAINT_17-2" PRIMARY KEY (realm_id, username);


--
-- Name: org_domain ORG_DOMAIN_pkey; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.org_domain
    ADD CONSTRAINT "ORG_DOMAIN_pkey" PRIMARY KEY (id, name);


--
-- Name: org ORG_pkey; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT "ORG_pkey" PRIMARY KEY (id);


--
-- Name: keycloak_role UK_J3RWUVD56ONTGSUHOGM184WW2-2; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT "UK_J3RWUVD56ONTGSUHOGM184WW2-2" UNIQUE (name, client_realm_constraint);


--
-- Name: client_auth_flow_bindings c_cli_flow_bind; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_auth_flow_bindings
    ADD CONSTRAINT c_cli_flow_bind PRIMARY KEY (client_id, binding_name);


--
-- Name: client_scope_client c_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope_client
    ADD CONSTRAINT c_cli_scope_bind PRIMARY KEY (client_id, scope_id);


--
-- Name: client_initial_access cnstr_client_init_acc_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT cnstr_client_init_acc_pk PRIMARY KEY (id);


--
-- Name: realm_default_groups con_group_id_def_groups; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT con_group_id_def_groups UNIQUE (group_id);


--
-- Name: broker_link constr_broker_link_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.broker_link
    ADD CONSTRAINT constr_broker_link_pk PRIMARY KEY (identity_provider, user_id);


--
-- Name: component_config constr_component_config_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT constr_component_config_pk PRIMARY KEY (id);


--
-- Name: component constr_component_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT constr_component_pk PRIMARY KEY (id);


--
-- Name: fed_user_required_action constr_fed_required_action; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_required_action
    ADD CONSTRAINT constr_fed_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: fed_user_attribute constr_fed_user_attr_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_attribute
    ADD CONSTRAINT constr_fed_user_attr_pk PRIMARY KEY (id);


--
-- Name: fed_user_consent constr_fed_user_consent_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_consent
    ADD CONSTRAINT constr_fed_user_consent_pk PRIMARY KEY (id);


--
-- Name: fed_user_credential constr_fed_user_cred_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_credential
    ADD CONSTRAINT constr_fed_user_cred_pk PRIMARY KEY (id);


--
-- Name: fed_user_group_membership constr_fed_user_group; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_group_membership
    ADD CONSTRAINT constr_fed_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: fed_user_role_mapping constr_fed_user_role; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_role_mapping
    ADD CONSTRAINT constr_fed_user_role PRIMARY KEY (role_id, user_id);


--
-- Name: federated_user constr_federated_user; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.federated_user
    ADD CONSTRAINT constr_federated_user PRIMARY KEY (id);


--
-- Name: realm_default_groups constr_realm_default_groups; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT constr_realm_default_groups PRIMARY KEY (realm_id, group_id);


--
-- Name: realm_enabled_event_types constr_realm_enabl_event_types; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT constr_realm_enabl_event_types PRIMARY KEY (realm_id, value);


--
-- Name: realm_events_listeners constr_realm_events_listeners; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT constr_realm_events_listeners PRIMARY KEY (realm_id, value);


--
-- Name: realm_supported_locales constr_realm_supported_locales; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT constr_realm_supported_locales PRIMARY KEY (realm_id, value);


--
-- Name: identity_provider constraint_2b; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT constraint_2b PRIMARY KEY (internal_id);


--
-- Name: client_attributes constraint_3c; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT constraint_3c PRIMARY KEY (client_id, name);


--
-- Name: event_entity constraint_4; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.event_entity
    ADD CONSTRAINT constraint_4 PRIMARY KEY (id);


--
-- Name: federated_identity constraint_40; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT constraint_40 PRIMARY KEY (identity_provider, user_id);


--
-- Name: realm constraint_4a; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT constraint_4a PRIMARY KEY (id);


--
-- Name: user_federation_provider constraint_5c; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT constraint_5c PRIMARY KEY (id);


--
-- Name: client constraint_7; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT constraint_7 PRIMARY KEY (id);


--
-- Name: scope_mapping constraint_81; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT constraint_81 PRIMARY KEY (client_id, role_id);


--
-- Name: client_node_registrations constraint_84; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT constraint_84 PRIMARY KEY (client_id, name);


--
-- Name: realm_attribute constraint_9; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT constraint_9 PRIMARY KEY (name, realm_id);


--
-- Name: realm_required_credential constraint_92; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT constraint_92 PRIMARY KEY (realm_id, type);


--
-- Name: keycloak_role constraint_a; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT constraint_a PRIMARY KEY (id);


--
-- Name: admin_event_entity constraint_admin_event_entity; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.admin_event_entity
    ADD CONSTRAINT constraint_admin_event_entity PRIMARY KEY (id);


--
-- Name: authenticator_config_entry constraint_auth_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authenticator_config_entry
    ADD CONSTRAINT constraint_auth_cfg_pk PRIMARY KEY (authenticator_id, name);


--
-- Name: authentication_execution constraint_auth_exec_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT constraint_auth_exec_pk PRIMARY KEY (id);


--
-- Name: authentication_flow constraint_auth_flow_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT constraint_auth_flow_pk PRIMARY KEY (id);


--
-- Name: authenticator_config constraint_auth_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT constraint_auth_pk PRIMARY KEY (id);


--
-- Name: user_role_mapping constraint_c; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT constraint_c PRIMARY KEY (role_id, user_id);


--
-- Name: composite_role constraint_composite_role; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT constraint_composite_role PRIMARY KEY (composite, child_role);


--
-- Name: identity_provider_config constraint_d; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT constraint_d PRIMARY KEY (identity_provider_id, name);


--
-- Name: policy_config constraint_dpc; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT constraint_dpc PRIMARY KEY (policy_id, name);


--
-- Name: realm_smtp_config constraint_e; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT constraint_e PRIMARY KEY (realm_id, name);


--
-- Name: credential constraint_f; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT constraint_f PRIMARY KEY (id);


--
-- Name: user_federation_config constraint_f9; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT constraint_f9 PRIMARY KEY (user_federation_provider_id, name);


--
-- Name: resource_server_perm_ticket constraint_fapmt; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT constraint_fapmt PRIMARY KEY (id);


--
-- Name: resource_server_resource constraint_farsr; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT constraint_farsr PRIMARY KEY (id);


--
-- Name: resource_server_policy constraint_farsrp; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT constraint_farsrp PRIMARY KEY (id);


--
-- Name: associated_policy constraint_farsrpap; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT constraint_farsrpap PRIMARY KEY (policy_id, associated_policy_id);


--
-- Name: resource_policy constraint_farsrpp; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT constraint_farsrpp PRIMARY KEY (resource_id, policy_id);


--
-- Name: resource_server_scope constraint_farsrs; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT constraint_farsrs PRIMARY KEY (id);


--
-- Name: resource_scope constraint_farsrsp; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT constraint_farsrsp PRIMARY KEY (resource_id, scope_id);


--
-- Name: scope_policy constraint_farsrsps; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT constraint_farsrsps PRIMARY KEY (scope_id, policy_id);


--
-- Name: user_entity constraint_fb; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT constraint_fb PRIMARY KEY (id);


--
-- Name: user_federation_mapper_config constraint_fedmapper_cfg_pm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT constraint_fedmapper_cfg_pm PRIMARY KEY (user_federation_mapper_id, name);


--
-- Name: user_federation_mapper constraint_fedmapperpm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT constraint_fedmapperpm PRIMARY KEY (id);


--
-- Name: fed_user_consent_cl_scope constraint_fgrntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.fed_user_consent_cl_scope
    ADD CONSTRAINT constraint_fgrntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent_client_scope constraint_grntcsnt_clsc_pm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT constraint_grntcsnt_clsc_pm PRIMARY KEY (user_consent_id, scope_id);


--
-- Name: user_consent constraint_grntcsnt_pm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT constraint_grntcsnt_pm PRIMARY KEY (id);


--
-- Name: keycloak_group constraint_group; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT constraint_group PRIMARY KEY (id);


--
-- Name: group_attribute constraint_group_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT constraint_group_attribute_pk PRIMARY KEY (id);


--
-- Name: group_role_mapping constraint_group_role; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT constraint_group_role PRIMARY KEY (role_id, group_id);


--
-- Name: identity_provider_mapper constraint_idpm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT constraint_idpm PRIMARY KEY (id);


--
-- Name: idp_mapper_config constraint_idpmconfig; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT constraint_idpmconfig PRIMARY KEY (idp_mapper_id, name);


--
-- Name: migration_model constraint_migmod; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.migration_model
    ADD CONSTRAINT constraint_migmod PRIMARY KEY (id);


--
-- Name: offline_client_session constraint_offl_cl_ses_pk3; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.offline_client_session
    ADD CONSTRAINT constraint_offl_cl_ses_pk3 PRIMARY KEY (user_session_id, client_id, client_storage_provider, external_client_id, offline_flag);


--
-- Name: offline_user_session constraint_offl_us_ses_pk2; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.offline_user_session
    ADD CONSTRAINT constraint_offl_us_ses_pk2 PRIMARY KEY (user_session_id, offline_flag);


--
-- Name: protocol_mapper constraint_pcm; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT constraint_pcm PRIMARY KEY (id);


--
-- Name: protocol_mapper_config constraint_pmconfig; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT constraint_pmconfig PRIMARY KEY (protocol_mapper_id, name);


--
-- Name: redirect_uris constraint_redirect_uris; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT constraint_redirect_uris PRIMARY KEY (client_id, value);


--
-- Name: required_action_config constraint_req_act_cfg_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.required_action_config
    ADD CONSTRAINT constraint_req_act_cfg_pk PRIMARY KEY (required_action_id, name);


--
-- Name: required_action_provider constraint_req_act_prv_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT constraint_req_act_prv_pk PRIMARY KEY (id);


--
-- Name: user_required_action constraint_required_action; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT constraint_required_action PRIMARY KEY (required_action, user_id);


--
-- Name: resource_uris constraint_resour_uris_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT constraint_resour_uris_pk PRIMARY KEY (resource_id, value);


--
-- Name: role_attribute constraint_role_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT constraint_role_attribute_pk PRIMARY KEY (id);


--
-- Name: revoked_token constraint_rt; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.revoked_token
    ADD CONSTRAINT constraint_rt PRIMARY KEY (id);


--
-- Name: user_attribute constraint_user_attribute_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT constraint_user_attribute_pk PRIMARY KEY (id);


--
-- Name: user_group_membership constraint_user_group; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT constraint_user_group PRIMARY KEY (group_id, user_id);


--
-- Name: web_origins constraint_web_origins; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT constraint_web_origins PRIMARY KEY (client_id, value);


--
-- Name: databasechangeloglock databasechangeloglock_pkey; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.databasechangeloglock
    ADD CONSTRAINT databasechangeloglock_pkey PRIMARY KEY (id);


--
-- Name: flyway_schema_history flyway_schema_history_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.flyway_schema_history
    ADD CONSTRAINT flyway_schema_history_pk PRIMARY KEY (installed_rank);


--
-- Name: client_scope_attributes pk_cl_tmpl_attr; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT pk_cl_tmpl_attr PRIMARY KEY (scope_id, name);


--
-- Name: client_scope pk_cli_template; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT pk_cli_template PRIMARY KEY (id);


--
-- Name: resource_server pk_resource_server; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server
    ADD CONSTRAINT pk_resource_server PRIMARY KEY (id);


--
-- Name: client_scope_role_mapping pk_template_scope; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT pk_template_scope PRIMARY KEY (scope_id, role_id);


--
-- Name: default_client_scope r_def_cli_scope_bind; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT r_def_cli_scope_bind PRIMARY KEY (realm_id, scope_id);


--
-- Name: realm_localizations realm_localizations_pkey; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_localizations
    ADD CONSTRAINT realm_localizations_pkey PRIMARY KEY (realm_id, locale);


--
-- Name: resource_attribute res_attr_pk; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT res_attr_pk PRIMARY KEY (id);


--
-- Name: keycloak_group sibling_names; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.keycloak_group
    ADD CONSTRAINT sibling_names UNIQUE (realm_id, parent_group, name);


--
-- Name: identity_provider uk_2daelwnibji49avxsrtuf6xj33; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT uk_2daelwnibji49avxsrtuf6xj33 UNIQUE (provider_alias, realm_id);


--
-- Name: client uk_b71cjlbenv945rb6gcon438at; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client
    ADD CONSTRAINT uk_b71cjlbenv945rb6gcon438at UNIQUE (realm_id, client_id);


--
-- Name: client_scope uk_cli_scope; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope
    ADD CONSTRAINT uk_cli_scope UNIQUE (realm_id, name);


--
-- Name: user_entity uk_dykn684sl8up1crfei6eckhd7; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_dykn684sl8up1crfei6eckhd7 UNIQUE (realm_id, email_constraint);


--
-- Name: user_consent uk_external_consent; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_external_consent UNIQUE (client_storage_provider, external_client_id, user_id);


--
-- Name: resource_server_resource uk_frsr6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5ha6 UNIQUE (name, owner, resource_server_id);


--
-- Name: resource_server_perm_ticket uk_frsr6t700s9v50bu18ws5pmt; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT uk_frsr6t700s9v50bu18ws5pmt UNIQUE (owner, requester, resource_server_id, resource_id, scope_id);


--
-- Name: resource_server_policy uk_frsrpt700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT uk_frsrpt700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: resource_server_scope uk_frsrst700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT uk_frsrst700s9v50bu18ws5ha6 UNIQUE (name, resource_server_id);


--
-- Name: user_consent uk_local_consent; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT uk_local_consent UNIQUE (client_id, user_id);


--
-- Name: org uk_org_alias; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_alias UNIQUE (realm_id, alias);


--
-- Name: org uk_org_group; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_group UNIQUE (group_id);


--
-- Name: org uk_org_name; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.org
    ADD CONSTRAINT uk_org_name UNIQUE (realm_id, name);


--
-- Name: realm uk_orvsdmla56612eaefiq6wl5oi; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm
    ADD CONSTRAINT uk_orvsdmla56612eaefiq6wl5oi UNIQUE (name);


--
-- Name: user_entity uk_ru8tt6t700s9v50bu18ws5ha6; Type: CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_entity
    ADD CONSTRAINT uk_ru8tt6t700s9v50bu18ws5ha6 UNIQUE (realm_id, username);


--
-- Name: flyway_schema_history flyway_schema_history_pk; Type: CONSTRAINT; Schema: user_db; Owner: citizix_user
--

ALTER TABLE ONLY user_db.flyway_schema_history
    ADD CONSTRAINT flyway_schema_history_pk PRIMARY KEY (installed_rank);


--
-- Name: user_record user_id_pk; Type: CONSTRAINT; Schema: user_db; Owner: citizix_user
--

ALTER TABLE ONLY user_db.user_record
    ADD CONSTRAINT user_id_pk PRIMARY KEY (user_id);


--
-- Name: flyway_schema_history_s_idx; Type: INDEX; Schema: invoice_db; Owner: citizix_user
--

CREATE INDEX flyway_schema_history_s_idx ON invoice_db.flyway_schema_history USING btree (success);


--
-- Name: fed_user_attr_long_values; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX fed_user_attr_long_values ON public.fed_user_attribute USING btree (long_value_hash, name);


--
-- Name: fed_user_attr_long_values_lower_case; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX fed_user_attr_long_values_lower_case ON public.fed_user_attribute USING btree (long_value_hash_lower_case, name);


--
-- Name: flyway_schema_history_s_idx; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX flyway_schema_history_s_idx ON public.flyway_schema_history USING btree (success);


--
-- Name: idx_admin_event_time; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_admin_event_time ON public.admin_event_entity USING btree (realm_id, admin_event_time);


--
-- Name: idx_assoc_pol_assoc_pol_id; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_assoc_pol_assoc_pol_id ON public.associated_policy USING btree (associated_policy_id);


--
-- Name: idx_auth_config_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_auth_config_realm ON public.authenticator_config USING btree (realm_id);


--
-- Name: idx_auth_exec_flow; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_auth_exec_flow ON public.authentication_execution USING btree (flow_id);


--
-- Name: idx_auth_exec_realm_flow; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_auth_exec_realm_flow ON public.authentication_execution USING btree (realm_id, flow_id);


--
-- Name: idx_auth_flow_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_auth_flow_realm ON public.authentication_flow USING btree (realm_id);


--
-- Name: idx_cl_clscope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_cl_clscope ON public.client_scope_client USING btree (scope_id);


--
-- Name: idx_client_att_by_name_value; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_client_att_by_name_value ON public.client_attributes USING btree (name, substr(value, 1, 255));


--
-- Name: idx_client_id; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_client_id ON public.client USING btree (client_id);


--
-- Name: idx_client_init_acc_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_client_init_acc_realm ON public.client_initial_access USING btree (realm_id);


--
-- Name: idx_clscope_attrs; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_clscope_attrs ON public.client_scope_attributes USING btree (scope_id);


--
-- Name: idx_clscope_cl; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_clscope_cl ON public.client_scope_client USING btree (client_id);


--
-- Name: idx_clscope_protmap; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_clscope_protmap ON public.protocol_mapper USING btree (client_scope_id);


--
-- Name: idx_clscope_role; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_clscope_role ON public.client_scope_role_mapping USING btree (scope_id);


--
-- Name: idx_compo_config_compo; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_compo_config_compo ON public.component_config USING btree (component_id);


--
-- Name: idx_component_provider_type; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_component_provider_type ON public.component USING btree (provider_type);


--
-- Name: idx_component_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_component_realm ON public.component USING btree (realm_id);


--
-- Name: idx_composite; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_composite ON public.composite_role USING btree (composite);


--
-- Name: idx_composite_child; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_composite_child ON public.composite_role USING btree (child_role);


--
-- Name: idx_defcls_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_defcls_realm ON public.default_client_scope USING btree (realm_id);


--
-- Name: idx_defcls_scope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_defcls_scope ON public.default_client_scope USING btree (scope_id);


--
-- Name: idx_event_time; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_event_time ON public.event_entity USING btree (realm_id, event_time);


--
-- Name: idx_fedidentity_feduser; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fedidentity_feduser ON public.federated_identity USING btree (federated_user_id);


--
-- Name: idx_fedidentity_user; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fedidentity_user ON public.federated_identity USING btree (user_id);


--
-- Name: idx_fu_attribute; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_attribute ON public.fed_user_attribute USING btree (user_id, realm_id, name);


--
-- Name: idx_fu_cnsnt_ext; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_cnsnt_ext ON public.fed_user_consent USING btree (user_id, client_storage_provider, external_client_id);


--
-- Name: idx_fu_consent; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_consent ON public.fed_user_consent USING btree (user_id, client_id);


--
-- Name: idx_fu_consent_ru; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_consent_ru ON public.fed_user_consent USING btree (realm_id, user_id);


--
-- Name: idx_fu_credential; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_credential ON public.fed_user_credential USING btree (user_id, type);


--
-- Name: idx_fu_credential_ru; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_credential_ru ON public.fed_user_credential USING btree (realm_id, user_id);


--
-- Name: idx_fu_group_membership; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_group_membership ON public.fed_user_group_membership USING btree (user_id, group_id);


--
-- Name: idx_fu_group_membership_ru; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_group_membership_ru ON public.fed_user_group_membership USING btree (realm_id, user_id);


--
-- Name: idx_fu_required_action; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_required_action ON public.fed_user_required_action USING btree (user_id, required_action);


--
-- Name: idx_fu_required_action_ru; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_required_action_ru ON public.fed_user_required_action USING btree (realm_id, user_id);


--
-- Name: idx_fu_role_mapping; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_role_mapping ON public.fed_user_role_mapping USING btree (user_id, role_id);


--
-- Name: idx_fu_role_mapping_ru; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_fu_role_mapping_ru ON public.fed_user_role_mapping USING btree (realm_id, user_id);


--
-- Name: idx_group_att_by_name_value; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_group_att_by_name_value ON public.group_attribute USING btree (name, ((value)::character varying(250)));


--
-- Name: idx_group_attr_group; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_group_attr_group ON public.group_attribute USING btree (group_id);


--
-- Name: idx_group_role_mapp_group; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_group_role_mapp_group ON public.group_role_mapping USING btree (group_id);


--
-- Name: idx_id_prov_mapp_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_id_prov_mapp_realm ON public.identity_provider_mapper USING btree (realm_id);


--
-- Name: idx_ident_prov_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_ident_prov_realm ON public.identity_provider USING btree (realm_id);


--
-- Name: idx_idp_for_login; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_idp_for_login ON public.identity_provider USING btree (realm_id, enabled, link_only, hide_on_login, organization_id);


--
-- Name: idx_idp_realm_org; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_idp_realm_org ON public.identity_provider USING btree (realm_id, organization_id);


--
-- Name: idx_keycloak_role_client; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_keycloak_role_client ON public.keycloak_role USING btree (client);


--
-- Name: idx_keycloak_role_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_keycloak_role_realm ON public.keycloak_role USING btree (realm);


--
-- Name: idx_offline_uss_by_broker_session_id; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_offline_uss_by_broker_session_id ON public.offline_user_session USING btree (broker_session_id, realm_id);


--
-- Name: idx_offline_uss_by_last_session_refresh; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_offline_uss_by_last_session_refresh ON public.offline_user_session USING btree (realm_id, offline_flag, last_session_refresh);


--
-- Name: idx_offline_uss_by_user; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_offline_uss_by_user ON public.offline_user_session USING btree (user_id, realm_id, offline_flag);


--
-- Name: idx_org_domain_org_id; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_org_domain_org_id ON public.org_domain USING btree (org_id);


--
-- Name: idx_perm_ticket_owner; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_perm_ticket_owner ON public.resource_server_perm_ticket USING btree (owner);


--
-- Name: idx_perm_ticket_requester; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_perm_ticket_requester ON public.resource_server_perm_ticket USING btree (requester);


--
-- Name: idx_protocol_mapper_client; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_protocol_mapper_client ON public.protocol_mapper USING btree (client_id);


--
-- Name: idx_realm_attr_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_attr_realm ON public.realm_attribute USING btree (realm_id);


--
-- Name: idx_realm_clscope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_clscope ON public.client_scope USING btree (realm_id);


--
-- Name: idx_realm_def_grp_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_def_grp_realm ON public.realm_default_groups USING btree (realm_id);


--
-- Name: idx_realm_evt_list_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_evt_list_realm ON public.realm_events_listeners USING btree (realm_id);


--
-- Name: idx_realm_evt_types_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_evt_types_realm ON public.realm_enabled_event_types USING btree (realm_id);


--
-- Name: idx_realm_master_adm_cli; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_master_adm_cli ON public.realm USING btree (master_admin_client);


--
-- Name: idx_realm_supp_local_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_realm_supp_local_realm ON public.realm_supported_locales USING btree (realm_id);


--
-- Name: idx_redir_uri_client; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_redir_uri_client ON public.redirect_uris USING btree (client_id);


--
-- Name: idx_req_act_prov_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_req_act_prov_realm ON public.required_action_provider USING btree (realm_id);


--
-- Name: idx_res_policy_policy; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_res_policy_policy ON public.resource_policy USING btree (policy_id);


--
-- Name: idx_res_scope_scope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_res_scope_scope ON public.resource_scope USING btree (scope_id);


--
-- Name: idx_res_serv_pol_res_serv; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_res_serv_pol_res_serv ON public.resource_server_policy USING btree (resource_server_id);


--
-- Name: idx_res_srv_res_res_srv; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_res_srv_res_res_srv ON public.resource_server_resource USING btree (resource_server_id);


--
-- Name: idx_res_srv_scope_res_srv; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_res_srv_scope_res_srv ON public.resource_server_scope USING btree (resource_server_id);


--
-- Name: idx_rev_token_on_expire; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_rev_token_on_expire ON public.revoked_token USING btree (expire);


--
-- Name: idx_role_attribute; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_role_attribute ON public.role_attribute USING btree (role_id);


--
-- Name: idx_role_clscope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_role_clscope ON public.client_scope_role_mapping USING btree (role_id);


--
-- Name: idx_scope_mapping_role; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_scope_mapping_role ON public.scope_mapping USING btree (role_id);


--
-- Name: idx_scope_policy_policy; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_scope_policy_policy ON public.scope_policy USING btree (policy_id);


--
-- Name: idx_update_time; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_update_time ON public.migration_model USING btree (update_time);


--
-- Name: idx_usconsent_clscope; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_usconsent_clscope ON public.user_consent_client_scope USING btree (user_consent_id);


--
-- Name: idx_usconsent_scope_id; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_usconsent_scope_id ON public.user_consent_client_scope USING btree (scope_id);


--
-- Name: idx_user_attribute; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_attribute ON public.user_attribute USING btree (user_id);


--
-- Name: idx_user_attribute_name; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_attribute_name ON public.user_attribute USING btree (name, value);


--
-- Name: idx_user_consent; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_consent ON public.user_consent USING btree (user_id);


--
-- Name: idx_user_credential; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_credential ON public.credential USING btree (user_id);


--
-- Name: idx_user_email; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_email ON public.user_entity USING btree (email);


--
-- Name: idx_user_group_mapping; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_group_mapping ON public.user_group_membership USING btree (user_id);


--
-- Name: idx_user_reqactions; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_reqactions ON public.user_required_action USING btree (user_id);


--
-- Name: idx_user_role_mapping; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_role_mapping ON public.user_role_mapping USING btree (user_id);


--
-- Name: idx_user_service_account; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_user_service_account ON public.user_entity USING btree (realm_id, service_account_client_link);


--
-- Name: idx_usr_fed_map_fed_prv; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_usr_fed_map_fed_prv ON public.user_federation_mapper USING btree (federation_provider_id);


--
-- Name: idx_usr_fed_map_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_usr_fed_map_realm ON public.user_federation_mapper USING btree (realm_id);


--
-- Name: idx_usr_fed_prv_realm; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_usr_fed_prv_realm ON public.user_federation_provider USING btree (realm_id);


--
-- Name: idx_web_orig_client; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX idx_web_orig_client ON public.web_origins USING btree (client_id);


--
-- Name: user_attr_long_values; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX user_attr_long_values ON public.user_attribute USING btree (long_value_hash, name);


--
-- Name: user_attr_long_values_lower_case; Type: INDEX; Schema: public; Owner: citizix_user
--

CREATE INDEX user_attr_long_values_lower_case ON public.user_attribute USING btree (long_value_hash_lower_case, name);


--
-- Name: flyway_schema_history_s_idx; Type: INDEX; Schema: user_db; Owner: citizix_user
--

CREATE INDEX flyway_schema_history_s_idx ON user_db.flyway_schema_history USING btree (success);


--
-- Name: identity_provider fk2b4ebc52ae5c3b34; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider
    ADD CONSTRAINT fk2b4ebc52ae5c3b34 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: client_attributes fk3c47c64beacca966; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_attributes
    ADD CONSTRAINT fk3c47c64beacca966 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: federated_identity fk404288b92ef007a6; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.federated_identity
    ADD CONSTRAINT fk404288b92ef007a6 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_node_registrations fk4129723ba992f594; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_node_registrations
    ADD CONSTRAINT fk4129723ba992f594 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: redirect_uris fk_1burs8pb4ouj97h5wuppahv9f; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.redirect_uris
    ADD CONSTRAINT fk_1burs8pb4ouj97h5wuppahv9f FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: user_federation_provider fk_1fj32f6ptolw2qy60cd8n01e8; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_provider
    ADD CONSTRAINT fk_1fj32f6ptolw2qy60cd8n01e8 FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_required_credential fk_5hg65lybevavkqfki3kponh9v; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_required_credential
    ADD CONSTRAINT fk_5hg65lybevavkqfki3kponh9v FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_attribute fk_5hrm2vlf9ql5fu022kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu022kqepovbr FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: user_attribute fk_5hrm2vlf9ql5fu043kqepovbr; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_attribute
    ADD CONSTRAINT fk_5hrm2vlf9ql5fu043kqepovbr FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: user_required_action fk_6qj3w1jw9cvafhe19bwsiuvmd; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_required_action
    ADD CONSTRAINT fk_6qj3w1jw9cvafhe19bwsiuvmd FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: keycloak_role fk_6vyqfe4cn4wlq8r6kt5vdsj5c; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.keycloak_role
    ADD CONSTRAINT fk_6vyqfe4cn4wlq8r6kt5vdsj5c FOREIGN KEY (realm) REFERENCES public.realm(id);


--
-- Name: realm_smtp_config fk_70ej8xdxgxd0b9hh6180irr0o; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_smtp_config
    ADD CONSTRAINT fk_70ej8xdxgxd0b9hh6180irr0o FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_attribute fk_8shxd6l3e9atqukacxgpffptw; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_attribute
    ADD CONSTRAINT fk_8shxd6l3e9atqukacxgpffptw FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: composite_role fk_a63wvekftu8jo1pnj81e7mce2; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_a63wvekftu8jo1pnj81e7mce2 FOREIGN KEY (composite) REFERENCES public.keycloak_role(id);


--
-- Name: authentication_execution fk_auth_exec_flow; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_flow FOREIGN KEY (flow_id) REFERENCES public.authentication_flow(id);


--
-- Name: authentication_execution fk_auth_exec_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authentication_execution
    ADD CONSTRAINT fk_auth_exec_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authentication_flow fk_auth_flow_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authentication_flow
    ADD CONSTRAINT fk_auth_flow_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: authenticator_config fk_auth_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.authenticator_config
    ADD CONSTRAINT fk_auth_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_role_mapping fk_c4fqv34p1mbylloxang7b1q3l; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_role_mapping
    ADD CONSTRAINT fk_c4fqv34p1mbylloxang7b1q3l FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: client_scope_attributes fk_cl_scope_attr_scope; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope_attributes
    ADD CONSTRAINT fk_cl_scope_attr_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_scope_role_mapping fk_cl_scope_rm_scope; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_scope_role_mapping
    ADD CONSTRAINT fk_cl_scope_rm_scope FOREIGN KEY (scope_id) REFERENCES public.client_scope(id);


--
-- Name: protocol_mapper fk_cli_scope_mapper; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_cli_scope_mapper FOREIGN KEY (client_scope_id) REFERENCES public.client_scope(id);


--
-- Name: client_initial_access fk_client_init_acc_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.client_initial_access
    ADD CONSTRAINT fk_client_init_acc_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: component_config fk_component_config; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.component_config
    ADD CONSTRAINT fk_component_config FOREIGN KEY (component_id) REFERENCES public.component(id);


--
-- Name: component fk_component_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.component
    ADD CONSTRAINT fk_component_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_default_groups fk_def_groups_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_default_groups
    ADD CONSTRAINT fk_def_groups_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_mapper_config fk_fedmapper_cfg; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_mapper_config
    ADD CONSTRAINT fk_fedmapper_cfg FOREIGN KEY (user_federation_mapper_id) REFERENCES public.user_federation_mapper(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_fedprv; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_fedprv FOREIGN KEY (federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_federation_mapper fk_fedmapperpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_mapper
    ADD CONSTRAINT fk_fedmapperpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: associated_policy fk_frsr5s213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsr5s213xcx4wnkog82ssrfy FOREIGN KEY (associated_policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrasp13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrasp13xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog82sspmt; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82sspmt FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_resource fk_frsrho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_resource
    ADD CONSTRAINT fk_frsrho213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog83sspmt; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog83sspmt FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_server_perm_ticket fk_frsrho213xcx4wnkog84sspmt; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrho213xcx4wnkog84sspmt FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: associated_policy fk_frsrpas14xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.associated_policy
    ADD CONSTRAINT fk_frsrpas14xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: scope_policy fk_frsrpass3xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.scope_policy
    ADD CONSTRAINT fk_frsrpass3xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_perm_ticket fk_frsrpo2128cx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_perm_ticket
    ADD CONSTRAINT fk_frsrpo2128cx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_server_policy fk_frsrpo213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_policy
    ADD CONSTRAINT fk_frsrpo213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: resource_scope fk_frsrpos13xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrpos13xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpos53xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpos53xcx4wnkog82ssrfy FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: resource_policy fk_frsrpp213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_policy
    ADD CONSTRAINT fk_frsrpp213xcx4wnkog82ssrfy FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: resource_scope fk_frsrps213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_scope
    ADD CONSTRAINT fk_frsrps213xcx4wnkog82ssrfy FOREIGN KEY (scope_id) REFERENCES public.resource_server_scope(id);


--
-- Name: resource_server_scope fk_frsrso213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_server_scope
    ADD CONSTRAINT fk_frsrso213xcx4wnkog82ssrfy FOREIGN KEY (resource_server_id) REFERENCES public.resource_server(id);


--
-- Name: composite_role fk_gr7thllb9lu8q4vqa4524jjy8; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.composite_role
    ADD CONSTRAINT fk_gr7thllb9lu8q4vqa4524jjy8 FOREIGN KEY (child_role) REFERENCES public.keycloak_role(id);


--
-- Name: user_consent_client_scope fk_grntcsnt_clsc_usc; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent_client_scope
    ADD CONSTRAINT fk_grntcsnt_clsc_usc FOREIGN KEY (user_consent_id) REFERENCES public.user_consent(id);


--
-- Name: user_consent fk_grntcsnt_user; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_consent
    ADD CONSTRAINT fk_grntcsnt_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: group_attribute fk_group_attribute_group; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.group_attribute
    ADD CONSTRAINT fk_group_attribute_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: group_role_mapping fk_group_role_group; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.group_role_mapping
    ADD CONSTRAINT fk_group_role_group FOREIGN KEY (group_id) REFERENCES public.keycloak_group(id);


--
-- Name: realm_enabled_event_types fk_h846o4h0w8epx5nwedrf5y69j; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_enabled_event_types
    ADD CONSTRAINT fk_h846o4h0w8epx5nwedrf5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: realm_events_listeners fk_h846o4h0w8epx5nxev9f5y69j; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_events_listeners
    ADD CONSTRAINT fk_h846o4h0w8epx5nxev9f5y69j FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: identity_provider_mapper fk_idpm_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider_mapper
    ADD CONSTRAINT fk_idpm_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: idp_mapper_config fk_idpmconfig; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.idp_mapper_config
    ADD CONSTRAINT fk_idpmconfig FOREIGN KEY (idp_mapper_id) REFERENCES public.identity_provider_mapper(id);


--
-- Name: web_origins fk_lojpho213xcx4wnkog82ssrfy; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.web_origins
    ADD CONSTRAINT fk_lojpho213xcx4wnkog82ssrfy FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: scope_mapping fk_ouse064plmlr732lxjcn1q5f1; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.scope_mapping
    ADD CONSTRAINT fk_ouse064plmlr732lxjcn1q5f1 FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: protocol_mapper fk_pcm_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.protocol_mapper
    ADD CONSTRAINT fk_pcm_realm FOREIGN KEY (client_id) REFERENCES public.client(id);


--
-- Name: credential fk_pfyr0glasqyl0dei3kl69r6v0; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.credential
    ADD CONSTRAINT fk_pfyr0glasqyl0dei3kl69r6v0 FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: protocol_mapper_config fk_pmconfig; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.protocol_mapper_config
    ADD CONSTRAINT fk_pmconfig FOREIGN KEY (protocol_mapper_id) REFERENCES public.protocol_mapper(id);


--
-- Name: default_client_scope fk_r_def_cli_scope_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.default_client_scope
    ADD CONSTRAINT fk_r_def_cli_scope_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: required_action_provider fk_req_act_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.required_action_provider
    ADD CONSTRAINT fk_req_act_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: resource_uris fk_resource_server_uris; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.resource_uris
    ADD CONSTRAINT fk_resource_server_uris FOREIGN KEY (resource_id) REFERENCES public.resource_server_resource(id);


--
-- Name: role_attribute fk_role_attribute_id; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.role_attribute
    ADD CONSTRAINT fk_role_attribute_id FOREIGN KEY (role_id) REFERENCES public.keycloak_role(id);


--
-- Name: realm_supported_locales fk_supported_locales_realm; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.realm_supported_locales
    ADD CONSTRAINT fk_supported_locales_realm FOREIGN KEY (realm_id) REFERENCES public.realm(id);


--
-- Name: user_federation_config fk_t13hpu1j94r2ebpekr39x5eu5; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_federation_config
    ADD CONSTRAINT fk_t13hpu1j94r2ebpekr39x5eu5 FOREIGN KEY (user_federation_provider_id) REFERENCES public.user_federation_provider(id);


--
-- Name: user_group_membership fk_user_group_user; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.user_group_membership
    ADD CONSTRAINT fk_user_group_user FOREIGN KEY (user_id) REFERENCES public.user_entity(id);


--
-- Name: policy_config fkdc34197cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.policy_config
    ADD CONSTRAINT fkdc34197cf864c4e43 FOREIGN KEY (policy_id) REFERENCES public.resource_server_policy(id);


--
-- Name: identity_provider_config fkdc4897cf864c4e43; Type: FK CONSTRAINT; Schema: public; Owner: citizix_user
--

ALTER TABLE ONLY public.identity_provider_config
    ADD CONSTRAINT fkdc4897cf864c4e43 FOREIGN KEY (identity_provider_id) REFERENCES public.identity_provider(internal_id);


--
-- PostgreSQL database dump complete
--

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

-- Dumped from database version 16.2 (Debian 16.2-1.pgdg120+2)
-- Dumped by pg_dump version 16.2 (Debian 16.2-1.pgdg120+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

--
-- PostgreSQL database cluster dump complete
--

