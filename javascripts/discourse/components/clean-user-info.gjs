import { hash } from "@ember/helper";
import { LinkTo } from "@ember/routing";
import PluginOutlet from "discourse/components/plugin-outlet";
import dBoundAvatar from "discourse/ui-kit/helpers/d-bound-avatar";
import dFormatDate from "discourse/ui-kit/helpers/d-format-date";
import icon from "discourse/ui-kit/helpers/d-icon";
import { i18n } from "discourse-i18n";

<template>
  {{#unless @outletArgs.collapsedInfo}}
    <div class="secondary" id="clean-user-info-panel">
      <table class="big-info">
        <tbody>
          <tr>
            {{#if @outletArgs.model.post_count}}
              <td class="post-count">
                {{@outletArgs.model.post_count}}
              </td>
            {{/if}}
            {{#if @outletArgs.model.total_followers}}
              <td class="total-followers">
                {{@outletArgs.model.total_followers}}
              </td>
            {{/if}}
            {{#if @outletArgs.model.total_following}}
              <td class="total-following">
                {{@outletArgs.model.total_following}}
              </td>
            {{/if}}
          </tr>
        </tbody>
        <tfoot>
          {{#if @outletArgs.model.post_count}}
            <td class="post_count">
              {{i18n
                "user.summary.post_count"
                count=@outletArgs.model.post_count
              }}
            </td>
          {{/if}}
          {{#if @outletArgs.model.total_followers}}
            <td class="total-followers">
              {{i18n "user.followers.label"}}
            </td>
          {{/if}}
          {{#if @outletArgs.model.total_following}}
            <td class="total-following">
              {{i18n "user.following.label"}}
            </td>
          {{/if}}
        </tfoot>
      </table>
      <table class="small-info">
        <tbody>
          {{#if @outletArgs.model.created_at}}<tr class="created-at">
              <th>
                {{icon "calendar-day"}}
                {{i18n "user.created"}}
              </th>
              <td> {{dFormatDate @outletArgs.model.created_at}} </td>
            </tr>
          {{/if}}
          {{#if @outletArgs.model.last_posted_at}}<tr class="last-posted-at">
              <th>
                {{icon "comment-dots"}}
                {{i18n "user.last_posted"}}
              </th>
              <td> {{dFormatDate @outletArgs.model.last_posted_at}}</td>
            </tr>
          {{/if}}
          {{#if @outletArgs.model.last_seen_at}}<tr class="last-seen-at">
              <th>
                {{icon "clock"}}
                {{i18n "user.last_seen"}}
              </th>
              <td> {{dFormatDate @outletArgs.model.last_seen_at}}</td>
            </tr>
          {{/if}}
          {{#if @outletArgs.model.profile_view_count}}
            <tr class="profile-view-count"><th>{{icon "chart-bar"}}
                {{i18n "views"}}</th><td
                class="profile-view-count"
              >{{@outletArgs.model.profile_view_count}}</td></tr>
          {{/if}}
          {{#if @outletArgs.model.invited_by}}
            <tr class="invited-by"><th>
                {{icon "user-plus"}}
                {{i18n "user.invited_by"}}
              </th><td>
                {{dBoundAvatar @outletArgs.model.invited_by "tiny"}}
                <LinkTo
                  @route="user"
                  @model={{@outletArgs.model.invited_by}}
                >{{@outletArgs.model.invited_by.username}}</LinkTo></td></tr>
          {{/if}}
          {{#if @outletArgs.model.trustLevel}}
            <tr class="trust-level"><th>{{icon "user-graduate"}}
                {{i18n "user.trust_level"}}</th><td
              >{{@outletArgs.model.trustLevel.name}}</td></tr>
          {{/if}}
          {{#if @outletArgs.model.displayGroups}}
            <tr class="group-names">
              <th>
                {{icon "layer-group"}}
                {{i18n
                  "groups.title"
                  count=@outletArgs.model.displayGroups.length
                }}
              </th>
              <td>
                {{#each @outletArgs.model.displayGroups as |group|}}
                  <span><LinkTo
                      @route="group"
                      @model={{group.name}}
                      class="group-link"
                    >{{group.name}}</LinkTo></span>
                {{/each}}

                <LinkTo
                  @route="groups"
                  @query={{hash username=@outletArgs.model.username}}
                >
                  ...
                </LinkTo>
              </td>
            </tr>
          {{/if}}
        </tbody>
      </table>
      <PluginOutlet
        @name="user-profile-secondary"
        @connectorTagName="div"
        @outletArgs={{hash model=@outletArgs.model}}
      />
    </div>
  {{/unless}}
</template>
