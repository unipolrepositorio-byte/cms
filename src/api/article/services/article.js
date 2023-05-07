'use strict';

/**
 * article service
 */

const { createCoreService } = require('@strapi/strapi').factories;

module.exports =  createCoreService('api::article.article', ( { strapi } ) => ({
    async search(query) {
        
        const results = await strapi.db.query('api::article.article').findMany({ where: {
            completeText: {
                $contains: query.completeText_contains
            }
        }})
        return results;
    }
}));