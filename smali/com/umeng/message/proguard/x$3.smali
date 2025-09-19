.class Lcom/umeng/message/proguard/x$3;
.super Ljava/lang/Object;
.source "UmengInAppMessageTracker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;IIIIIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:I

.field final synthetic g:I

.field final synthetic h:I

.field final synthetic i:I

.field final synthetic j:Lcom/umeng/message/proguard/x;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/x;Ljava/lang/String;IIIIIIII)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/umeng/message/proguard/x$3;->j:Lcom/umeng/message/proguard/x;

    iput-object p2, p0, Lcom/umeng/message/proguard/x$3;->a:Ljava/lang/String;

    iput p3, p0, Lcom/umeng/message/proguard/x$3;->b:I

    iput p4, p0, Lcom/umeng/message/proguard/x$3;->c:I

    iput p5, p0, Lcom/umeng/message/proguard/x$3;->d:I

    iput p6, p0, Lcom/umeng/message/proguard/x$3;->e:I

    iput p7, p0, Lcom/umeng/message/proguard/x$3;->f:I

    iput p8, p0, Lcom/umeng/message/proguard/x$3;->g:I

    iput p9, p0, Lcom/umeng/message/proguard/x$3;->h:I

    iput p10, p0, Lcom/umeng/message/proguard/x$3;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 159
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/x;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "track in app msg begin"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v0, v2, v1}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 160
    iget-object v3, p0, Lcom/umeng/message/proguard/x$3;->j:Lcom/umeng/message/proguard/x;

    iget-object v4, p0, Lcom/umeng/message/proguard/x$3;->a:Ljava/lang/String;

    iget v5, p0, Lcom/umeng/message/proguard/x$3;->b:I

    iget v6, p0, Lcom/umeng/message/proguard/x$3;->c:I

    iget v7, p0, Lcom/umeng/message/proguard/x$3;->d:I

    iget v8, p0, Lcom/umeng/message/proguard/x$3;->e:I

    iget v9, p0, Lcom/umeng/message/proguard/x$3;->f:I

    iget v10, p0, Lcom/umeng/message/proguard/x$3;->g:I

    iget v11, p0, Lcom/umeng/message/proguard/x$3;->h:I

    iget v12, p0, Lcom/umeng/message/proguard/x$3;->i:I

    invoke-static/range {v3 .. v12}, Lcom/umeng/message/proguard/x;->a(Lcom/umeng/message/proguard/x;Ljava/lang/String;IIIIIIII)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "success"

    .line 162
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ok"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    invoke-static {}, Lcom/umeng/message/proguard/x;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "track in app msg success"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 166
    iget-object v1, p0, Lcom/umeng/message/proguard/x$3;->j:Lcom/umeng/message/proguard/x;

    invoke-static {v1}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/umeng/message/proguard/x$3;->a:Ljava/lang/String;

    iget v4, p0, Lcom/umeng/message/proguard/x$3;->b:I

    iget v5, p0, Lcom/umeng/message/proguard/x$3;->c:I

    iget v6, p0, Lcom/umeng/message/proguard/x$3;->d:I

    iget v7, p0, Lcom/umeng/message/proguard/x$3;->e:I

    iget v8, p0, Lcom/umeng/message/proguard/x$3;->f:I

    iget v9, p0, Lcom/umeng/message/proguard/x$3;->g:I

    iget v10, p0, Lcom/umeng/message/proguard/x$3;->h:I

    iget v11, p0, Lcom/umeng/message/proguard/x$3;->i:I

    invoke-virtual/range {v2 .. v11}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;IIIIIIII)V

    .line 168
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
