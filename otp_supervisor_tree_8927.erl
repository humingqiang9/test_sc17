%% OTP Application Supervisor Tree
%% This module demonstrates a complete OTP application structure with a supervisor tree

-module(otp_supervisor_tree_8927).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    start_link().

stop(_State) ->
    ok.

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%====================================================================
%% Supervisor callbacks
%%====================================================================

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % Example worker process
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]},
        
        % Example gen_server process
        #{id => example_server,
          start => {example_server, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_server]}
    ],
    
    % Supervisor strategy configuration
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 100},
    
    {ok, {SupFlags, ChildSpecs}}.

%%====================================================================
%% Additional example worker module (behind supervisor)
%%====================================================================

% -module(example_worker).
% -behaviour(gen_server).
% 
% -export([start_link/0]).
% -export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).
% 
% start_link() ->
%     gen_server:start_link(?MODULE, [], []).
% 
% init([]) ->
%     {ok, undefined}.
% 
% handle_call(_Request, _From, State) ->
%     {reply, ignored, State}.
% 
% handle_cast(_Msg, State) ->
%     {noreply, State}.
% 
% handle_info(_Info, State) ->
%     {noreply, State}.
% 
% terminate(_Reason, _State) ->
%     ok.
% 
% code_change(_OldVsn, State, _Extra) ->
%     {ok, State}.

%%====================================================================
%% Additional example server module (behind supervisor)
%%====================================================================

% -module(example_server).
% -behaviour(gen_server).
% 
% -export([start_link/0]).
% -export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).
% 
% start_link() ->
%     gen_server:start_link(?MODULE, [], []).
% 
% init([]) ->
%     {ok, undefined}.
% 
% handle_call(_Request, _From, State) ->
%     {reply, ignored, State}.
% 
% handle_cast(_Msg, State) ->
%     {noreply, State}.
% 
% handle_info(_Info, State) ->
%     {noreply, State}.
% 
% terminate(_Reason, _State) ->
%     ok.
% 
% code_change(_OldVsn, State, _Extra) ->
%     {ok, State}.