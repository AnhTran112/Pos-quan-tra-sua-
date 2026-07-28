package com.pos.service;

import com.pos.dao.StoreConfigDao;
import com.pos.entity.StoreConfig;

public class StoreConfigService {
    private final StoreConfigDao dao = new StoreConfigDao();

    public StoreConfig getConfig() {
        return dao.getConfig();
    }

    public void updateConfig(StoreConfig config) {
        dao.saveOrUpdate(config);
    }
}
