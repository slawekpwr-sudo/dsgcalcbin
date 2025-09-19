.class public Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory;
.super Ljava/lang/Object;
.source "DependencyInjectionFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newInstance(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-static {p0, p1, v0}, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory;->newInstance(Ljava/lang/Class;[Ljava/lang/Object;Ljava/util/BitSet;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Ljava/lang/Class;[Ljava/lang/Object;Ljava/util/BitSet;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    if-eqz v0, :cond_1

    .line 66
    array-length v2, v0

    const/16 v3, 0x3f

    if-gt v2, v3, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "More than 63 arguments are not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_1
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "construction-type"

    const/4 v10, 0x1

    if-eqz v0, :cond_1b

    .line 75
    array-length v11, v0

    if-lez v11, :cond_1b

    .line 77
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v11

    .line 78
    array-length v12, v11

    if-le v12, v10, :cond_2

    .line 79
    new-instance v12, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$1;

    invoke-direct {v12}, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$1;-><init>()V

    invoke-static {v11, v12}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 87
    :cond_2
    array-length v12, v0

    new-array v12, v12, [Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;

    const/4 v13, 0x0

    .line 88
    :goto_1
    array-length v14, v0

    if-ge v13, v14, :cond_5

    .line 89
    aget-object v14, v0, v13

    .line 90
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    .line 91
    invoke-virtual {v15}, Ljava/lang/Class;->isPrimitive()Z

    move-result v16

    if-eqz v16, :cond_3

    .line 92
    invoke-static {v15}, Lcom/thoughtworks/xstream/core/util/Primitives;->box(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v15

    goto :goto_2

    .line 93
    :cond_3
    const-class v10, Lcom/thoughtworks/xstream/core/util/TypedNull;

    if-ne v15, v10, :cond_4

    .line 94
    check-cast v14, Lcom/thoughtworks/xstream/core/util/TypedNull;

    invoke-virtual {v14}, Lcom/thoughtworks/xstream/core/util/TypedNull;->getType()Ljava/lang/Class;

    move-result-object v15

    const/4 v14, 0x0

    .line 98
    :cond_4
    :goto_2
    new-instance v10, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;

    invoke-direct {v10, v15, v14}, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    aput-object v10, v12, v13

    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x1

    goto :goto_1

    :cond_5
    const v10, 0x7fffffff

    const/4 v6, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const v14, 0x7fffffff

    const/4 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    :goto_3
    if-nez v10, :cond_18

    .line 103
    array-length v7, v11

    if-ge v13, v7, :cond_18

    .line 104
    aget-object v7, v11, v13

    .line 105
    invoke-virtual {v7}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 106
    array-length v9, v8

    array-length v4, v0

    if-le v9, v4, :cond_6

    goto :goto_4

    .line 108
    :cond_6
    array-length v4, v8

    if-nez v4, :cond_7

    if-nez v15, :cond_18

    move-object v8, v7

    const-wide/16 v22, 0x1

    goto/16 :goto_e

    .line 114
    :cond_7
    array-length v4, v8

    if-le v14, v4, :cond_a

    if-eqz v15, :cond_9

    :cond_8
    :goto_4
    const/4 v5, 0x0

    const-wide/16 v22, 0x1

    goto/16 :goto_d

    .line 118
    :cond_9
    array-length v14, v8

    :cond_a
    const/4 v4, 0x0

    .line 121
    :goto_5
    array-length v5, v8

    if-ge v4, v5, :cond_c

    .line 122
    aget-object v5, v8, v4

    invoke-virtual {v5}, Ljava/lang/Class;->isPrimitive()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 123
    aget-object v5, v8, v4

    invoke-static {v5}, Lcom/thoughtworks/xstream/core/util/Primitives;->box(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v5

    aput-object v5, v8, v4

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 129
    :cond_c
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v17, 0x0

    .line 132
    :goto_6
    array-length v9, v8

    if-ge v4, v9, :cond_e

    array-length v9, v8

    add-int/2addr v9, v5

    sub-int/2addr v9, v4

    array-length v0, v12

    if-gt v9, v0, :cond_e

    .line 133
    aget-object v0, v8, v4

    aget-object v9, v12, v5

    iget-object v9, v9, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    invoke-virtual {v0, v9}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 134
    aget-object v0, v12, v5

    iget-object v0, v0, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->value:Ljava/lang/Object;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v22, 0x1

    shl-long v24, v22, v5

    or-long v17, v17, v24

    add-int/lit8 v4, v4, 0x1

    .line 136
    array-length v0, v8

    if-ne v4, v0, :cond_d

    move-object v10, v7

    goto :goto_7

    :cond_d
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p1

    goto :goto_6

    :cond_e
    :goto_7
    if-nez v10, :cond_8

    .line 148
    array-length v0, v12

    new-array v0, v0, [Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;

    .line 149
    array-length v4, v0

    const/4 v5, 0x0

    invoke-static {v12, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 150
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v4, 0x0

    const-wide/16 v17, 0x0

    .line 152
    :goto_8
    array-length v9, v8

    if-ge v4, v9, :cond_15

    const/4 v9, -0x1

    const/4 v9, 0x0

    const/16 v21, -0x1

    .line 154
    :goto_9
    array-length v5, v0

    if-ge v9, v5, :cond_13

    .line 155
    aget-object v5, v0, v9

    if-nez v5, :cond_f

    move-object/from16 v25, v7

    goto :goto_a

    .line 158
    :cond_f
    aget-object v5, v0, v9

    iget-object v5, v5, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    move-object/from16 v25, v7

    aget-object v7, v8, v4

    if-ne v5, v7, :cond_10

    move/from16 v21, v9

    goto :goto_b

    .line 162
    :cond_10
    aget-object v5, v8, v4

    aget-object v7, v0, v9

    iget-object v7, v7, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    invoke-virtual {v5, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_12

    if-ltz v21, :cond_11

    .line 164
    aget-object v5, v0, v21

    iget-object v5, v5, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    aget-object v7, v0, v9

    iget-object v7, v7, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    if-eq v5, v7, :cond_12

    aget-object v5, v0, v21

    iget-object v5, v5, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    aget-object v7, v0, v9

    iget-object v7, v7, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->type:Ljava/lang/Class;

    invoke-virtual {v5, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_12

    :cond_11
    move/from16 v21, v9

    :cond_12
    :goto_a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v7, v25

    goto :goto_9

    :cond_13
    move-object/from16 v25, v7

    :goto_b
    if-ltz v21, :cond_14

    .line 173
    aget-object v5, v0, v21

    iget-object v5, v5, Lcom/thoughtworks/xstream/core/util/DependencyInjectionFactory$TypedValue;->value:Ljava/lang/Object;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v22, 0x1

    shl-long v26, v22, v21

    or-long v17, v17, v26

    const/4 v5, 0x0

    .line 175
    aput-object v5, v0, v21

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v7, v25

    const/4 v5, 0x0

    goto :goto_8

    :cond_14
    const/4 v5, 0x0

    const-wide/16 v22, 0x1

    const/4 v0, 0x0

    goto :goto_c

    :cond_15
    move-object/from16 v25, v7

    const/4 v5, 0x0

    const-wide/16 v22, 0x1

    const/4 v0, 0x1

    :goto_c
    if-eqz v0, :cond_17

    if-eqz v15, :cond_16

    cmp-long v0, v17, v19

    if-ltz v0, :cond_16

    goto :goto_d

    .line 188
    :cond_16
    invoke-virtual {v2}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move-object v6, v0

    move-wide/from16 v19, v17

    move-object/from16 v15, v25

    :cond_17
    :goto_d
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    goto/16 :goto_3

    :cond_18
    const-wide/16 v22, 0x1

    move-object v8, v10

    :goto_e
    if-nez v8, :cond_1a

    if-eqz v15, :cond_19

    .line 203
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 204
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-wide/from16 v17, v19

    goto :goto_f

    .line 197
    :cond_19
    new-instance v0, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;

    const-string v1, "Cannot construct type, none of the arguments match any constructor\'s parameters"

    invoke-direct {v0, v1}, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;-><init>(Ljava/lang/String;)V

    .line 199
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    throw v0

    :cond_1a
    move-object v15, v8

    goto :goto_f

    :cond_1b
    const/4 v5, 0x0

    const-wide/16 v22, 0x1

    move-object v15, v5

    const-wide/16 v17, 0x0

    :goto_f
    if-nez v15, :cond_1c

    .line 214
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    goto :goto_10

    .line 216
    :cond_1c
    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_10
    if-eqz v1, :cond_1e

    .line 219
    invoke-virtual/range {p2 .. p2}, Ljava/util/BitSet;->clear()V

    const/4 v2, 0x0

    :goto_11
    cmp-long v4, v22, v17

    if-gez v4, :cond_1e

    and-long v4, v17, v22

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_1d

    .line 223
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1d
    const/4 v4, 0x1

    shl-long v22, v22, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1e
    return-object v0

    :catch_0
    move-exception v0

    goto :goto_12

    :catch_1
    move-exception v0

    goto :goto_12

    :catch_2
    move-exception v0

    .line 233
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_12

    :catch_3
    move-exception v0

    goto :goto_12

    :catch_4
    move-exception v0

    .line 239
    :goto_12
    new-instance v1, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;

    const-string v2, "Cannot construct type"

    invoke-direct {v1, v2, v0}, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 240
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/thoughtworks/xstream/converters/reflection/ObjectAccessException;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    throw v1
.end method
