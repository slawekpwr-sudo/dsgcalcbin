.class Lcom/umeng/message/tag/TagManager$6;
.super Ljava/lang/Object;
.source "TagManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/tag/TagManager;->getWeightedTags(Lcom/umeng/message/api/UPushTagCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/api/UPushTagCallback;

.field final synthetic b:Lcom/umeng/message/tag/TagManager;


# direct methods
.method constructor <init>(Lcom/umeng/message/tag/TagManager;Lcom/umeng/message/api/UPushTagCallback;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lcom/umeng/message/tag/TagManager$6;->b:Lcom/umeng/message/tag/TagManager;

    iput-object p2, p0, Lcom/umeng/message/tag/TagManager$6;->a:Lcom/umeng/message/api/UPushTagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const-string v0, "getWeightedTags:"

    const-string v1, "TagManager"

    .line 416
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    .line 418
    iget-object v3, p0, Lcom/umeng/message/tag/TagManager$6;->b:Lcom/umeng/message/tag/TagManager;

    invoke-static {v3}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 422
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    .line 423
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$6;->b:Lcom/umeng/message/tag/TagManager;

    .line 424
    invoke-static {v3}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v3

    invoke-virtual {v3}, Lcom/umeng/message/MessageSharedPrefs;->getListWeightedTagsInterval()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    .line 423
    invoke-static {v4, v3, v5}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    .line 426
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    :cond_1
    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 431
    :try_start_0
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$6;->b:Lcom/umeng/message/tag/TagManager;

    invoke-static {v6}, Lcom/umeng/message/tag/TagManager;->d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;

    move-result-object v6

    .line 432
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$6;->b:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/tag/TagManager;->e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;

    move-result-object v7

    invoke-interface {v7, v6}, Lcom/umeng/message/common/inter/ITagManager;->getWeightedTags(Lorg/json/JSONObject;)Ljava/util/Hashtable;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 434
    invoke-virtual {v2, v6}, Ljava/util/Hashtable;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 441
    :cond_2
    :try_start_1
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$6;->a:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v6, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v5

    .line 443
    invoke-static {v1, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catchall_1
    move-exception v6

    goto :goto_1

    :catch_0
    move-exception v6

    :try_start_2
    new-array v7, v3, [Ljava/lang/Object;

    const-string v8, "getWeightedTags failed:"

    aput-object v8, v7, v4

    aput-object v6, v7, v5

    .line 438
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 441
    :try_start_3
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$6;->a:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v6, v4, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v5

    .line 443
    invoke-static {v1, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void

    .line 441
    :goto_1
    :try_start_4
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$6;->a:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v7, v4, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v5

    .line 443
    invoke-static {v1, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 445
    :goto_2
    throw v6
.end method
