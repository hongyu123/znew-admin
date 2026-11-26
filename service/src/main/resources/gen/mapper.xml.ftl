<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN" "http://mybatis.org/dtd/mybatis-3-mapper.dtd">

<mapper namespace="${packageName}.service.${projectName}.${beanName}.${className}Mapper">

    <select id="list" resultType="${packageName}.model.po.${projectName}.${className}">
        select
            a.${pk.columnName},
        <#list columnList as c>
            <#if c_has_next>
            a.${c.columnName},
            <#else>
            a.${c.columnName}
            </#if>
        </#list>
        from ${tableName} a
        <where>
            <#if logicDeleted>
                a.${logicDeleted.columnName}=0
            </#if>
            <if test="po.${pk.fieldName}!=null">
                and a.${pk.columnName}=${r'#{'}po.${pk.fieldName}}
            </if>
        <#list columnList as c>
            <#if c.javaType=='String'>
            <if test="po.${c.fieldName}!=null and po.${c.fieldName}!=''">
                and a.${c.columnName}=${r'#{'}po.${c.fieldName}}
            </if>
            <if test="page.params.${c.fieldName}_like!=null and page.params.${c.fieldName}_like!=''">
                and a.${c.columnName} like concat(${r'#{'}page.params.${c.fieldName}_like},'%')
            </if>
            <#elseif c.dataType=='date'|| c.dataType=='datetime'>
            <if test="po.${c.fieldName}!=null">
                and a.${c.columnName}=${r'#{'}po.${c.fieldName}}
            </if>
            <if test="page.params.${c.fieldName}_lt!=null and page.params.${c.fieldName}_lt!=''">
                and a.${c.columnName} &lt;= ${r'#{'}page.params.${c.fieldName}_lt}
            </if>
            <if test="page.params.${c.fieldName}_gt!=null and page.params.${c.fieldName}_gt!=''">
                and a.${c.columnName} &gt;= ${r'#{'}page.params.${c.fieldName}_gt}
            </if>
            <#else>
            <if test="po.${c.fieldName}!=null">
                and a.${c.columnName}=${r'#{'}po.${c.fieldName}}
            </if>
            </#if>
        </#list>
        </where>
        <if test="page.sortByField!=null and page.sortByWay!=null">
            order by a.${r'${'}page.sortByField} ${r'${'}page.sortByWay}
        </if>
    </select>

</mapper>
