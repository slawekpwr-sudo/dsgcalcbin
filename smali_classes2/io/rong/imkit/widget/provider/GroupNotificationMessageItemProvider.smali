.class public Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "GroupNotificationMessageItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/GroupNotificationMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    messageContent = Lio/rong/message/GroupNotificationMessage;
    showPortrait = false
    showProgress = false
    showSummaryWithName = false
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method private jsonToBean(Ljava/lang/String;)Lio/rong/imkit/model/GroupNotificationMessageData;
    .locals 11

    const-string v0, "newCreatorName"

    const-string v1, "newCreatorId"

    const-string v2, "oldCreatorName"

    const-string v3, "oldCreatorId"

    const-string v4, "targetUserDisplayNames"

    const-string v5, "targetUserIds"

    const-string v6, "timestamp"

    const-string v7, "targetGroupName"

    const-string v8, "operatorNickname"

    .line 315
    new-instance v9, Lio/rong/imkit/model/GroupNotificationMessageData;

    invoke-direct {v9}, Lio/rong/imkit/model/GroupNotificationMessageData;-><init>()V

    .line 317
    :try_start_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 318
    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 319
    invoke-virtual {v10, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setOperatorNickname(Ljava/lang/String;)V

    .line 321
    :cond_0
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 322
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setTargetGroupName(Ljava/lang/String;)V

    .line 324
    :cond_1
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 325
    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v9, v6, v7}, Lio/rong/imkit/model/GroupNotificationMessageData;->setTimestamp(J)V

    .line 327
    :cond_2
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    .line 328
    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v5, 0x0

    .line 329
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_3

    .line 330
    invoke-virtual {v9}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserIds()Ljava/util/List;

    move-result-object v7

    invoke-virtual {p1, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 333
    :cond_3
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 334
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 335
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v6, v4, :cond_4

    .line 336
    invoke-virtual {v9}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserDisplayNames()Ljava/util/List;

    move-result-object v4

    invoke-virtual {p1, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 339
    :cond_4
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 340
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setOldCreatorId(Ljava/lang/String;)V

    .line 342
    :cond_5
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 343
    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setOldCreatorName(Ljava/lang/String;)V

    .line 345
    :cond_6
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 346
    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setNewCreatorId(Ljava/lang/String;)V

    .line 348
    :cond_7
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 349
    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Lio/rong/imkit/model/GroupNotificationMessageData;->setNewCreatorName(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 353
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_8
    :goto_2
    return-object v9
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/GroupNotificationMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->bindView(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 11

    .line 35
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;

    if-eqz p3, :cond_11

    if-eqz p4, :cond_11

    if-eqz p3, :cond_0

    .line 38
    :try_start_0
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getData()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p2, :cond_0

    return-void

    :catch_0
    move-exception p1

    goto/16 :goto_8

    .line 43
    :cond_0
    :try_start_1
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getData()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->jsonToBean(Ljava/lang/String;)Lio/rong/imkit/model/GroupNotificationMessageData;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 48
    :try_start_2
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getOperation()Ljava/lang/String;

    move-result-object p4

    .line 49
    invoke-virtual {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;->getOperatorNickname()Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getOperatorUserId()Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_1

    .line 53
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 55
    invoke-virtual {v3}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 57
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getOperatorUserId()Ljava/lang/String;

    move-result-object v0

    .line 61
    :cond_1
    invoke-virtual {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserDisplayNames()Ljava/util/List;

    move-result-object v3

    .line 62
    invoke-virtual {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserIds()Ljava/util/List;

    move-result-object v4

    .line 65
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v4, :cond_2

    .line 67
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ne v9, v8, :cond_2

    .line 68
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_0

    :cond_2
    move-object v9, v6

    :goto_0
    if-eqz v3, :cond_5

    .line 72
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-ne v10, v8, :cond_3

    .line 73
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    goto :goto_2

    .line 74
    :cond_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-le v10, v8, :cond_5

    .line 75
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 77
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    sget v10, Lio/rong/imkit/R$string;->rc_item_divided_string:I

    invoke-virtual {v5, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 80
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 81
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v8

    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 85
    :cond_5
    :goto_2
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "Add"

    .line 86
    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v10, 0x2

    if-eqz v3, :cond_8

    .line 87
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 88
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p3, Lio/rong/imkit/R$string;->rc_item_join_group:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 92
    :cond_6
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getOperatorUserId()Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p3

    invoke-virtual {p3}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_3

    .line 96
    :cond_7
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {v5, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 99
    :goto_3
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_item_invitation:I

    new-array p3, v10, [Ljava/lang/Object;

    aput-object v0, p3, v7

    aput-object v6, p3, v8

    invoke-virtual {v5, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    :cond_8
    const-string v3, "Kicked"

    .line 101
    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    if-eqz v4, :cond_11

    .line 105
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_11

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 106
    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    .line 108
    sget p3, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 109
    iget-object p4, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    sget v3, Lio/rong/imkit/R$string;->rc_item_remove_self:I

    new-array v4, v10, [Ljava/lang/Object;

    aput-object p3, v4, v7

    aput-object v0, v4, v8

    invoke-virtual {v5, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 111
    :cond_9
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    move-object p3, v0

    goto :goto_5

    .line 115
    :cond_a
    sget p3, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 118
    :goto_5
    iget-object p4, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    sget v3, Lio/rong/imkit/R$string;->rc_item_remove_group_member:I

    new-array v4, v10, [Ljava/lang/Object;

    aput-object p3, v4, v7

    aput-object v6, v4, v8

    invoke-virtual {v5, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    :cond_b
    const-string v3, "Create"

    .line 122
    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 123
    new-instance p2, Lio/rong/imkit/model/GroupNotificationMessageData;

    invoke-direct {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 125
    :try_start_3
    invoke-virtual {p3}, Lio/rong/message/GroupNotificationMessage;->getData()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->jsonToBean(Ljava/lang/String;)Lio/rong/imkit/model/GroupNotificationMessageData;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 131
    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_c

    goto :goto_6

    .line 134
    :cond_c
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {v5, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 136
    :goto_6
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_item_created_group:I

    new-array p3, v8, [Ljava/lang/Object;

    aput-object v0, p3, v7

    invoke-virtual {v5, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    :catch_1
    move-exception p1

    .line 127
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    :cond_d
    const-string p3, "Dismiss"

    .line 137
    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    .line 138
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p3, Lio/rong/imkit/R$string;->rc_item_dismiss_groups:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    :cond_e
    const-string p3, "Quit"

    .line 139
    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_f

    .line 140
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p3, Lio/rong/imkit/R$string;->rc_item_quit_groups:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    :cond_f
    const-string p3, "Rename"

    .line 141
    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_11

    .line 144
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_10

    .line 146
    invoke-virtual {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetGroupName()Ljava/lang/String;

    move-result-object p2

    goto :goto_7

    .line 148
    :cond_10
    sget p3, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {v5, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-virtual {p2}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetGroupName()Ljava/lang/String;

    move-result-object p2

    .line 151
    :goto_7
    iget-object p1, p1, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    sget p3, Lio/rong/imkit/R$string;->rc_item_change_group_name:I

    new-array p4, v10, [Ljava/lang/Object;

    aput-object v0, p4, v7

    aput-object p2, p4, v8

    invoke-virtual {v5, p3, p4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    :catch_2
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    .line 155
    :goto_8
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_11
    :goto_9
    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p2, Lio/rong/message/GroupNotificationMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/GroupNotificationMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/GroupNotificationMessage;)Landroid/text/Spannable;
    .locals 12

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 169
    :try_start_0
    invoke-virtual {p2}, Lio/rong/message/GroupNotificationMessage;->getData()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return-object v0

    :catch_0
    move-exception p2

    goto/16 :goto_b

    .line 172
    :cond_0
    :try_start_1
    invoke-virtual {p2}, Lio/rong/message/GroupNotificationMessage;->getData()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->jsonToBean(Ljava/lang/String;)Lio/rong/imkit/model/GroupNotificationMessageData;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 177
    :try_start_2
    invoke-virtual {p2}, Lio/rong/message/GroupNotificationMessage;->getOperation()Ljava/lang/String;

    move-result-object v2

    .line 178
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupNotificationMessageData;->getOperatorNickname()Ljava/lang/String;

    move-result-object v3

    .line 179
    invoke-virtual {p2}, Lio/rong/message/GroupNotificationMessage;->getOperatorUserId()Ljava/lang/String;

    move-result-object v4

    .line 180
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v5

    if-nez v3, :cond_2

    .line 183
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v6

    invoke-virtual {v6, v4}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 185
    invoke-virtual {v6}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v3

    :cond_1
    if-nez v3, :cond_2

    .line 188
    invoke-virtual {p2}, Lio/rong/message/GroupNotificationMessage;->getOperatorUserId()Ljava/lang/String;

    move-result-object v3

    .line 191
    :cond_2
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserDisplayNames()Ljava/util/List;

    move-result-object p2

    .line 192
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetUserIds()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    .line 196
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ne v9, v8, :cond_3

    .line 197
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    goto :goto_0

    :cond_3
    move-object v9, v0

    :goto_0
    if-eqz p2, :cond_6

    .line 201
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v10

    if-ne v10, v8, :cond_4

    .line 202
    invoke-interface {p2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    goto :goto_2

    .line 203
    :cond_4
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-le v10, v8, :cond_6

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 205
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 206
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    sget v10, Lio/rong/imkit/R$string;->rc_item_divided_string:I

    invoke-virtual {p1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 209
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 210
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v8

    invoke-virtual {p2, v7, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 215
    :cond_6
    :goto_2
    new-instance p2, Landroid/text/SpannableString;

    const-string v10, ""

    invoke-direct {p2, v10}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const-string v10, "Add"

    .line 216
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v11, 0x2

    if-eqz v10, :cond_9

    .line 218
    :try_start_3
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 219
    new-instance v0, Landroid/text/SpannableString;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lio/rong/imkit/R$string;->rc_item_join_group:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 223
    :cond_7
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_3

    .line 227
    :cond_8
    sget v1, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 230
    :goto_3
    new-instance v1, Landroid/text/SpannableString;

    sget v2, Lio/rong/imkit/R$string;->rc_item_invitation:I

    new-array v4, v11, [Ljava/lang/Object;

    aput-object v3, v4, v7

    aput-object v0, v4, v8

    invoke-virtual {p1, v2, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object p2, v1

    goto/16 :goto_a

    :catch_1
    move-exception v0

    .line 233
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_a

    :cond_9
    const-string v9, "Kicked"

    .line 235
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    if-eqz v6, :cond_12

    .line 239
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 240
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 242
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 243
    new-instance v2, Landroid/text/SpannableString;

    sget v6, Lio/rong/imkit/R$string;->rc_item_remove_self:I

    new-array v9, v11, [Ljava/lang/Object;

    aput-object p2, v9, v7

    aput-object v3, v9, v8

    invoke-virtual {p1, v6, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :goto_5
    move-object p2, v2

    goto :goto_4

    .line 245
    :cond_a
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    move-object p2, v3

    goto :goto_6

    .line 249
    :cond_b
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 252
    :goto_6
    new-instance v2, Landroid/text/SpannableString;

    sget v6, Lio/rong/imkit/R$string;->rc_item_remove_group_member:I

    new-array v9, v11, [Ljava/lang/Object;

    aput-object p2, v9, v7

    aput-object v0, v9, v8

    invoke-virtual {p1, v6, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_c
    const-string v0, "Create"

    .line 256
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 258
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_d

    goto :goto_7

    .line 261
    :cond_d
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 263
    :goto_7
    new-instance p2, Landroid/text/SpannableString;

    sget v0, Lio/rong/imkit/R$string;->rc_item_created_group:I

    new-array v1, v8, [Ljava/lang/Object;

    aput-object v3, v1, v7

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto/16 :goto_a

    :cond_e
    const-string v0, "Dismiss"

    .line 265
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 266
    new-instance p2, Landroid/text/SpannableString;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lio/rong/imkit/R$string;->rc_item_dismiss_groups:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_a

    :cond_f
    const-string v0, "Quit"

    .line 267
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 268
    new-instance p2, Landroid/text/SpannableString;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lio/rong/imkit/R$string;->rc_item_quit_groups:I

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_a

    :cond_10
    const-string v0, "Rename"

    .line 269
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 272
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11

    .line 274
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetGroupName()Ljava/lang/String;

    move-result-object p2

    goto :goto_8

    .line 276
    :cond_11
    sget p2, Lio/rong/imkit/R$string;->rc_item_you:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 277
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupNotificationMessageData;->getTargetGroupName()Ljava/lang/String;

    move-result-object p2

    .line 279
    :goto_8
    new-instance v0, Landroid/text/SpannableString;

    sget v1, Lio/rong/imkit/R$string;->rc_item_change_group_name:I

    new-array v2, v11, [Ljava/lang/Object;

    aput-object v3, v2, v7

    aput-object p2, v2, v8

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :goto_9
    move-object p2, v0

    :cond_12
    :goto_a
    return-object p2

    :catch_2
    move-exception p2

    .line 174
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-object v0

    .line 284
    :goto_b
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 286
    new-instance p2, Landroid/text/SpannableString;

    sget v0, Lio/rong/imkit/R$string;->rc_item_group_notification_summary:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p1, Lio/rong/message/GroupNotificationMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->getContentSummary(Lio/rong/message/GroupNotificationMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/GroupNotificationMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 301
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$layout;->rc_item_group_information_notification_message:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 302
    new-instance p2, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;

    invoke-direct {p2, v0}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;-><init>(Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$1;)V

    .line 303
    sget v0, Lio/rong/imkit/R$id;->rc_msg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    .line 304
    iget-object v0, p2, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 305
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/GroupNotificationMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->onItemClick(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/GroupNotificationMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/GroupNotificationMessageItemProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/message/GroupNotificationMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
