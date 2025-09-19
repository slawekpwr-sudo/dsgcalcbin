.class Lcom/umeng/message/tag/TagManager$2;
.super Ljava/lang/Object;
.source "TagManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/tag/TagManager;->addWeightedTags(Lcom/umeng/message/api/UPushTagCallback;Ljava/util/Hashtable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/Hashtable;

.field final synthetic b:Lcom/umeng/message/api/UPushTagCallback;

.field final synthetic c:Lcom/umeng/message/tag/TagManager;


# direct methods
.method constructor <init>(Lcom/umeng/message/tag/TagManager;Ljava/util/Hashtable;Lcom/umeng/message/api/UPushTagCallback;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/umeng/message/tag/TagManager$2;->c:Lcom/umeng/message/tag/TagManager;

    iput-object p2, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    iput-object p3, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "addWeightedTags error:"

    const-string v1, "TagManager"

    .line 177
    new-instance v2, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-direct {v2}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>()V

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 180
    :try_start_0
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$2;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v6}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;)Z

    move-result v6

    if-nez v6, :cond_0

    const-string v6, "No utdid or device token"

    .line 182
    invoke-virtual {v2, v6}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    .line 183
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 234
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 187
    :cond_0
    :try_start_2
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    if-eqz v6, :cond_6

    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->size()I

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_2

    .line 195
    :cond_1
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->size()I

    move-result v6

    const/16 v7, 0x40

    if-le v6, v7, :cond_2

    const-string v6, "The maximum number of adding weighted tags per request is 64"

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    .line 197
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 198
    invoke-virtual {v2, v6}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 234
    :try_start_3
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    .line 203
    :cond_2
    :try_start_4
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v6

    .line 204
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$2;->c:Lcom/umeng/message/tag/TagManager;

    .line 205
    invoke-static {v6}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v6

    invoke-virtual {v6}, Lcom/umeng/message/MessageSharedPrefs;->getAddWeightedTagsInterval()Ljava/lang/String;

    move-result-object v6

    iget-object v8, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    .line 204
    invoke-static {v7, v6, v8}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;Ljava/util/Hashtable;)Ljava/lang/String;

    move-result-object v6

    .line 208
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    .line 209
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 210
    invoke-virtual {v2, v6}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 234
    :try_start_5
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-void

    .line 216
    :cond_3
    :try_start_6
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 217
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    invoke-virtual {v7}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 218
    iget-object v9, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    invoke-virtual {v9, v8}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_4

    .line 220
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_0

    .line 223
    :cond_5
    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$2;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v7}, Lcom/umeng/message/tag/TagManager;->d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "tags"

    .line 224
    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 225
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$2;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v6}, Lcom/umeng/message/tag/TagManager;->e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;

    move-result-object v6

    iget-object v8, p0, Lcom/umeng/message/tag/TagManager$2;->a:Ljava/util/Hashtable;

    invoke-interface {v6, v7, v8}, Lcom/umeng/message/common/inter/ITagManager;->addWeightedTags(Lorg/json/JSONObject;Ljava/util/Hashtable;)Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_1

    :catch_0
    move-exception v6

    :try_start_7
    new-array v7, v3, [Ljava/lang/Object;

    aput-object v0, v7, v5

    aput-object v6, v7, v4

    .line 228
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    const/4 v4, 0x0

    .line 234
    :goto_1
    :try_start_8
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v4, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_3

    :cond_6
    :goto_2
    :try_start_9
    const-string v6, "No weighted tags"

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    .line 189
    invoke-static {v1, v7}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    invoke-virtual {v2, v6}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 234
    :try_start_a
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_3
    return-void

    :catchall_4
    move-exception v6

    :try_start_b
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v5

    aput-object v6, v3, v4

    .line 231
    invoke-static {v1, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 234
    :try_start_c
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    :goto_3
    return-void

    :catchall_6
    move-exception v0

    :try_start_d
    iget-object v1, p0, Lcom/umeng/message/tag/TagManager$2;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v1, v5, v2}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 237
    :catchall_7
    throw v0
.end method
