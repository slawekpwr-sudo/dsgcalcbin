.class Lcom/umeng/message/proguard/x$4;
.super Ljava/lang/Object;
.source "UmengInAppMessageTracker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/x;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/x;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/x;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/umeng/message/proguard/x$4;->a:Lcom/umeng/message/proguard/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    const/4 v0, 0x0

    .line 197
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/proguard/x$4;->a:Lcom/umeng/message/proguard/x;

    invoke-static {v1}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->j()Ljava/util/ArrayList;

    move-result-object v1

    .line 198
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/umeng/message/proguard/u;

    .line 199
    iget-object v3, p0, Lcom/umeng/message/proguard/x$4;->a:Lcom/umeng/message/proguard/x;

    iget-object v4, v2, Lcom/umeng/message/proguard/u;->b:Ljava/lang/String;

    iget v5, v2, Lcom/umeng/message/proguard/u;->c:I

    iget v6, v2, Lcom/umeng/message/proguard/u;->d:I

    iget v7, v2, Lcom/umeng/message/proguard/u;->e:I

    iget v8, v2, Lcom/umeng/message/proguard/u;->f:I

    iget v9, v2, Lcom/umeng/message/proguard/u;->g:I

    iget v10, v2, Lcom/umeng/message/proguard/u;->h:I

    iget v11, v2, Lcom/umeng/message/proguard/u;->i:I

    iget v12, v2, Lcom/umeng/message/proguard/u;->j:I

    invoke-static/range {v3 .. v12}, Lcom/umeng/message/proguard/x;->a(Lcom/umeng/message/proguard/x;Ljava/lang/String;IIIIIIII)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    const-string v4, "success"

    .line 202
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "ok"

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 203
    iget-object v3, p0, Lcom/umeng/message/proguard/x$4;->a:Lcom/umeng/message/proguard/x;

    invoke-static {v3}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v3

    iget-object v2, v2, Lcom/umeng/message/proguard/u;->b:Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->h(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 207
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 209
    :cond_1
    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Z)Z

    return-void

    :goto_1
    invoke-static {v0}, Lcom/umeng/message/proguard/x;->a(Z)Z

    .line 210
    throw v1
.end method
