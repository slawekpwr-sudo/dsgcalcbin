.class Lcom/umeng/message/tag/TagManager$3;
.super Ljava/lang/Object;
.source "TagManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/tag/TagManager;->deleteTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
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

    .line 251
    iput-object p1, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    iput-object p2, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "No tags."

    const-string v1, "deleteTags error:"

    const-string v2, "TagManager"

    .line 254
    new-instance v3, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-direct {v3}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>()V

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 257
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v7

    .line 258
    iget-object v8, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v7

    invoke-virtual {v7}, Lcom/umeng/message/MessageSharedPrefs;->getDeleteTagsInterval()Ljava/lang/String;

    move-result-object v7

    iget-object v9, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    invoke-static {v8, v7, v9}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 259
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 260
    invoke-virtual {v3, v7}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 293
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v6, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 264
    :cond_0
    :try_start_2
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/tag/TagManager;->b(Lcom/umeng/message/tag/TagManager;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v0, "tag server disable."

    .line 265
    invoke-virtual {v3, v0}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 293
    :try_start_3
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v6, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    .line 269
    :cond_1
    :try_start_4
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v0, "check request failed."

    .line 270
    invoke-virtual {v3, v0}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 293
    :try_start_5
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v6, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-void

    .line 274
    :cond_2
    :try_start_6
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    array-length v7, v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-nez v7, :cond_3

    goto :goto_1

    .line 282
    :cond_3
    :try_start_7
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v0}, Lcom/umeng/message/tag/TagManager;->d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "tags"

    .line 283
    iget-object v8, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    invoke-static {v8}, Lcom/umeng/message/proguard/ai;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 284
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$3;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/tag/TagManager;->e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;

    move-result-object v7

    iget-object v8, p0, Lcom/umeng/message/tag/TagManager$3;->a:[Ljava/lang/String;

    invoke-interface {v7, v0, v8}, Lcom/umeng/message/common/inter/ITagManager;->deleteTags(Lorg/json/JSONObject;[Ljava/lang/String;)Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_8
    new-array v7, v4, [Ljava/lang/Object;

    aput-object v1, v7, v6

    aput-object v0, v7, v5

    .line 287
    invoke-static {v2, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    const/4 v5, 0x0

    .line 293
    :goto_0
    :try_start_9
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_2

    :cond_4
    :goto_1
    :try_start_a
    new-array v7, v5, [Ljava/lang/Object;

    aput-object v0, v7, v6

    .line 275
    invoke-static {v2, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 276
    invoke-virtual {v3, v0}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 293
    :try_start_b
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :catchall_3
    return-void

    :catchall_4
    move-exception v0

    :try_start_c
    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v6

    aput-object v0, v4, v5

    .line 290
    invoke-static {v2, v4}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 293
    :try_start_d
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v6, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    :goto_2
    return-void

    :catchall_6
    move-exception v0

    :try_start_e
    iget-object v1, p0, Lcom/umeng/message/tag/TagManager$3;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v1, v6, v3}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 296
    :catchall_7
    throw v0
.end method
