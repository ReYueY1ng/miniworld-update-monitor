 {
  conf = {
    switch = 1,
    version_min = '1.23.0',
    list = {
      {
        item_type = '1',
        minicoin_month = '10000',
        reg_days = 0,
        version_min = '1.23.0',
      },
      {
        item_type = '2',
        minicoin_month = '4000',
        reg_days = 0,
        version_min = '1.23.0',
      },
      {
        item_type = '3',
        minicoin_month = '999999',
        reg_days = 0,
        version_min = '1.23.0',
      },
      {
        item_type = '4',
        minicoin_month = '999999',
        reg_days = 0,
        version_min = '1.23.0',
      },
      {
        item_type = '5',
        minicoin_month = '999999',
        reg_days = 0,
        version_min = '1.23.0',
      },
      {
        item_type = '6',
        minicoin_month = '999999',
        reg_days = 0,
        version_min = '1.23.0',
      },
    },
    present_cfg = {
      switch = false,
      group_id = 'oc_da81bc1c84b5168adbd67e393aa328bc',
      new_user = 1813206440,
      limit_cfg = {
        {
          login_days_min = 1,
          login_days_max = 1,
          cost_total_min = 0,
          cost_total_max = 10,
          limit = 100,
        },
        {
          login_days_min = 1,
          login_days_max = 1,
          cost_total_min = 11,
          cost_total_max = 30,
          limit = 200,
        },
        {
          login_days_min = 1,
          login_days_max = 1,
          cost_total_min = 31,
          cost_total_max = 50,
          limit = 300,
        },
        {
          login_days_min = 1,
          login_days_max = 36500,
          cost_total_min = 51,
          cost_total_max = 99999999,
          limit = 99999999,
        },
      },
    },
  },
}