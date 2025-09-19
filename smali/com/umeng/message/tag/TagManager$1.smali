.class Lcom/umeng/message/tag/TagManager$1;
.super Ljava/lang/Object;
.source "TagManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/tag/TagManager;->addTags(Lcom/umeng/message/api/UPushTagCallback;[Ljava/lang/String;)V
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

    .line 91
    iput-object p1, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    iput-object p2, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    const-string v0, "TagManager"

    .line 94
    new-instance v1, Lcom/umeng/message/common/inter/ITagManager$Result;

    invoke-direct {v1}, Lcom/umeng/message/common/inter/ITagManager$Result;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 97
    :try_start_0
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    if-eqz v4, :cond_7

    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    array-length v4, v4

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 104
    :cond_0
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v4}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "No utdid or device_token"

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v3

    .line 106
    invoke-static {v0, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 107
    invoke-virtual {v1, v4}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 163
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void

    .line 111
    :cond_1
    :try_start_2
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v4}, Lcom/umeng/message/tag/TagManager;->b(Lcom/umeng/message/tag/TagManager;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "Tag api is disabled by the server"

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v3

    .line 113
    invoke-static {v0, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    invoke-virtual {v1, v4}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 163
    :try_start_3
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-void

    .line 119
    :cond_2
    :try_start_4
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v4

    .line 120
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v4}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v6

    invoke-virtual {v6}, Lcom/umeng/message/MessageSharedPrefs;->getAddTagsInterval()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lcom/umeng/message/tag/TagManager;->a(Lcom/umeng/message/tag/TagManager;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 121
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    new-array v4, v2, [Ljava/lang/String;

    aput-object v5, v4, v3

    .line 122
    invoke-static {v0, v3, v4}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 123
    invoke-virtual {v1, v5}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 163
    :try_start_5
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-void

    .line 128
    :cond_3
    :try_start_6
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 130
    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_5

    aget-object v9, v6, v8

    .line 131
    invoke-static {v4}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v10

    invoke-virtual {v10, v9}, Lcom/umeng/message/MessageSharedPrefs;->isTagSet(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 132
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-nez v10, :cond_4

    const/4 v10, 0x0

    :try_start_7
    const-string v11, "UTF-8"

    .line 135
    invoke-virtual {v9, v11}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10
    :try_end_7
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_1

    :catch_0
    move-exception v11

    .line 137
    :try_start_8
    invoke-virtual {v11}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :goto_1
    if-eqz v10, :cond_4

    .line 139
    array-length v11, v10

    const/16 v12, 0x80

    if-gt v11, v12, :cond_4

    array-length v10, v10

    if-lez v10, :cond_4

    .line 140
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 145
    :cond_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_6

    .line 146
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v4}, Lcom/umeng/message/tag/TagManager;->c(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 163
    :try_start_9
    iget-object v1, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v1, v2, v0}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    return-void

    .line 152
    :cond_6
    :try_start_a
    iget-object v4, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v4}, Lcom/umeng/message/tag/TagManager;->d(Lcom/umeng/message/tag/TagManager;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "tags"

    .line 153
    invoke-static {v5}, Lcom/umeng/message/proguard/ai;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 154
    iget-object v5, p0, Lcom/umeng/message/tag/TagManager$1;->c:Lcom/umeng/message/tag/TagManager;

    invoke-static {v5}, Lcom/umeng/message/tag/TagManager;->e(Lcom/umeng/message/tag/TagManager;)Lcom/umeng/message/common/inter/ITagManager;

    move-result-object v5

    iget-object v6, p0, Lcom/umeng/message/tag/TagManager$1;->a:[Ljava/lang/String;

    invoke-interface {v5, v4, v6}, Lcom/umeng/message/common/inter/ITagManager;->addTags(Lorg/json/JSONObject;[Ljava/lang/String;)Lcom/umeng/message/common/inter/ITagManager$Result;

    move-result-object v1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_2

    :catch_1
    :try_start_b
    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "add tag error!"

    aput-object v5, v4, v3

    .line 157
    invoke-static {v0, v4}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    const/4 v2, 0x0

    .line 163
    :goto_2
    :try_start_c
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v2, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_4

    :cond_7
    :goto_3
    :try_start_d
    const-string v4, "No tags"

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v3

    .line 99
    invoke-static {v0, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    invoke-virtual {v1, v4}, Lcom/umeng/message/common/inter/ITagManager$Result;->setErrors(Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 163
    :try_start_e
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catchall_4
    return-void

    :catchall_5
    move-exception v4

    const/4 v5, 0x2

    :try_start_f
    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "addTags error:"

    aput-object v6, v5, v3

    aput-object v4, v5, v2

    .line 160
    invoke-static {v0, v5}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 163
    :try_start_10
    iget-object v0, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v0, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    :catchall_6
    :goto_4
    return-void

    :catchall_7
    move-exception v0

    :try_start_11
    iget-object v2, p0, Lcom/umeng/message/tag/TagManager$1;->b:Lcom/umeng/message/api/UPushTagCallback;

    invoke-interface {v2, v3, v1}, Lcom/umeng/message/api/UPushTagCallback;->onMessage(ZLjava/lang/Object;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 166
    :catchall_8
    throw v0
.end method
