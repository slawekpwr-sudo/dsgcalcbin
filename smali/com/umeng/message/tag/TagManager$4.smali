.class Lcom/umeng/message/tag/TagManager$4;
.super Ljava/lang/Object;
.source "TagManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/tag/TagManager;->deleteWeightedTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[Ljava/lang/String;

.field final synthetic b:Lcom/umeng/message/api/UPushTagCallback;

.field final synthetic c:Lcom/umeng/message/tag/TagManager;


# direct methods
.method constructor <init>(Lcom/umeng/message/tag/TagManager;[Ljava/lang/String;Lcom/umeng/message/api/UPushTagCallback;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/umeng/message/tag/TagManager$4;->c:Lcom/umeng/message/tag/TagManager;

    iput-object p2, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "TagManager"

    .line 306
    new-instance v1, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-direct {v1}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>()V

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 309
    :try_start_0
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$4;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v5}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "check request failed."

    .line 311
    invoke-virtual {v1, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v5, v6, v4

    .line 312
    invoke-static {v0, v6}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 356
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 316
    :cond_0
    :try_start_2
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    array-length v5, v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 324
    :cond_1
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    array-length v5, v5

    const/16 v6, 0x40

    if-le v5, v6, :cond_2

    const-string v5, "tags count must be <= 64"

    .line 326
    invoke-virtual {v1, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v5, v6, v4

    .line 327
    invoke-static {v0, v6}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 356
    :try_start_3
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    .line 332
    :cond_2
    :try_start_4
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    .line 333
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$4;->c:Lcom/umeng/message/tag/TagManager;

    .line 334
    invoke-static {v5}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v5

    invoke-virtual {v5}, Lcom/umeng/message/MessageSharedPrefs;->getDeleteWeightedTagsInterval()Ljava/lang/String;

    move-result-object v5

    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    .line 333
    invoke-static {v6, v5, v7}, Lcom/umeng/message/tag/TagManager;->b(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 337
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v5, v6, v4

    .line 338
    invoke-static {v0, v6}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 339
    invoke-virtual {v1, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 356
    :try_start_5
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-void

    .line 345
    :cond_3
    :try_start_6
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$4;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v5}, Lcom/umeng/message/tag/TagManager;->d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "tags"

    .line 346
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    invoke-static {v7}, Lcom/umeng/message/proguard/ai;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 347
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$4;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v6}, Lcom/umeng/message/tag/TagManager;->e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;

    move-result-object v6

    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$4;->a:[Ljava/lang/String;

    invoke-interface {v6, v5, v7}, Lcom/umeng/message/common/inter/ITagManager;->deleteWeightedTags(Lorg/json/JSONObject;[Ljava/lang/String;)Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_0

    :catch_0
    move-exception v5

    :try_start_7
    new-array v6, v2, [Ljava/lang/Object;

    const-string v7, "deleteWeightedTags failed:"

    aput-object v7, v6, v4

    aput-object v5, v6, v3

    .line 350
    invoke-static {v0, v6}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    const/4 v3, 0x0

    .line 356
    :goto_0
    :try_start_8
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_2

    :cond_4
    :goto_1
    :try_start_9
    const-string v5, "No tags."

    .line 318
    invoke-virtual {v1, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v5, v6, v4

    .line 319
    invoke-static {v0, v6}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 356
    :try_start_a
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    return-void

    :catchall_4
    move-exception v5

    :try_start_b
    new-array v2, v2, [Ljava/lang/Object;

    const-string v6, "deleteWeightedTags:"

    aput-object v6, v2, v4

    aput-object v5, v2, v3

    .line 353
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 356
    :try_start_c
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    :goto_2
    return-void

    :catchall_6
    move-exception v0

    :try_start_d
    iget-object v2, p0, Lcom/umeng/message/tag/TagManager$4;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v2, v4, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 359
    :catchall_7
    throw v0
.end method
