'use strict';


/**
 * article controller
 */

const { createCoreController } = require('@strapi/strapi').factories;

module.exports = createCoreController('api::article.article', ({ strapi }) => ({    
    async search(ctx) {
        const { query } = ctx.request;
        const { search } = query;
        const criterial = {};
        if (search) {
            criterial.completeText_contains = search;
        }
        const results = await strapi.service('api::article.article').search(criterial);
        return results;
    }
}));
