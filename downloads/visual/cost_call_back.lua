 {
  call_back_cfg = {
    coin_switch = 1,
    bean_switch = 1,
    notify_cfg = {
      {
        startTime = 1724688000000,
        endTime = 1893427200000,
        cost_type = 1,
        map_list = {},
        reason_list = {},
        filter_reason_list = {
          {
            filter_reason = 'red_packet_make',
          },
        },
        callback_func = 'mission_proxy_cost_callback',
      },
      {
        startTime = 1724688000000,
        endTime = 1893427200000,
        cost_type = 2,
        map_list = {},
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'mission_proxy_cost_callback',
      },
      {
        startTime = 1674266400000,
        endTime = 1676476799000,
        cost_type = 1,
        map_list = {},
        reason_list = {},
        filter_reason_list = {
          {
            filter_reason = '[biz]css_items_remove',
          },
          {
            filter_reason = '[biz]css_items_reissue',
          },
          {
            filter_reason = 'gm_refund_empty_minicoin',
          },
          {
            filter_reason = 'gm_supply_minicoin',
          },
          {
            filter_reason = 'gm_test_account',
          },
          {
            filter_reason = 'gm_internal_benefits',
          },
          {
            filter_reason = 'gm_error_recovery',
          },
          {
            filter_reason = 'red_packet_make',
          },
        },
        callback_func = 'set_spring_energy',
      },
      {
        startTime = 1707271200000,
        endTime = 1716062400000,
        cost_type = 1,
        map_list = {
          {
            id = '23670836025262',
          },
          {
            id = '7113245720505',
          },
          {
            id = '71541575816570',
          },
          {
            id = '64227458972164',
          },
          {
            id = '34606343868130',
          },
        },
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'set_mission_cost_cb',
      },
      {
        startTime = 1707271200000,
        endTime = 1716048000000,
        cost_type = 1,
        map_list = {
          {
            id = '7113245720505',
          },
          {
            id = '23670836025262',
          },
          {
            id = '71541575816570',
          },
          {
            id = '64227458972164',
          },
          {
            id = '34606343868130',
          },
        },
        reason_list = {},
        filter_reason_list = {
          {
            filter_reason = '[biz]css_items_remove',
          },
          {
            filter_reason = '[biz]css_items_reissue',
          },
          {
            filter_reason = 'gm_refund_empty_minicoin',
          },
          {
            filter_reason = 'gm_supply_minicoin',
          },
          {
            filter_reason = 'gm_test_account',
          },
          {
            filter_reason = 'gm_internal_benefits',
          },
          {
            filter_reason = 'gm_error_recovery',
          },
          {
            filter_reason = 'red_packet_make',
          },
        },
        callback_func = 'set_mission_acc_cost',
      },
      {
        startTime = 1676822400000,
        endTime = 1677081599000,
        cost_type = 2,
        map_list = {},
        reason_list = {
          {
            reason = 'building_bag_unlock',
          },
          {
            reason = 'buy_avatar_mall_bean',
          },
        },
        filter_reason_list = {},
        callback_func = 'set_mission_acc_cost',
      },
      {
        startTime = 1677427200000,
        endTime = 1680451200000,
        cost_type = 2,
        map_list = {
          {
            id = '23670836025262',
          },
          {
            id = '38707856400399',
          },
        },
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'set_mission_sevencele_cost',
      },
      {
        startTime = 1690214400000,
        endTime = 1690221600000,
        cost_type = 1,
        map_list = {},
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'present_cost_callback',
      },
      {
        startTime = 1695093453000,
        endTime = 1701357457000,
        cost_type = 2,
        map_list = {},
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'mission_activity_cost_callback',
      },
      {
        startTime = 1695093534000,
        endTime = 1701357537000,
        cost_type = 1,
        map_list = {},
        reason_list = {},
        filter_reason_list = {},
        callback_func = 'mission_activity_cost_callback',
      },
    },
  },
}