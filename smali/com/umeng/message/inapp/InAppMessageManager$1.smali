.class Lcom/umeng/message/inapp/InAppMessageManager$1;
.super Ljava/lang/Object;
.source "InAppMessageManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;IIIIIIII)V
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

.field final synthetic j:Lcom/umeng/message/inapp/InAppMessageManager;


# direct methods
.method constructor <init>(Lcom/umeng/message/inapp/InAppMessageManager;Ljava/lang/String;IIIIIIII)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->j:Lcom/umeng/message/inapp/InAppMessageManager;

    iput-object p2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->a:Ljava/lang/String;

    iput p3, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->b:I

    iput p4, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->c:I

    iput p5, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->d:I

    iput p6, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->e:I

    iput p7, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->f:I

    iput p8, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->g:I

    iput p9, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->h:I

    iput p10, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    const/4 v0, 0x0

    .line 236
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->j:Lcom/umeng/message/inapp/InAppMessageManager;

    iget-object v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/inapp/InAppMessageManager;Ljava/lang/String;)Lcom/umeng/message/proguard/u;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 239
    new-instance v12, Lcom/umeng/message/proguard/u;

    iget-object v3, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->a:Ljava/lang/String;

    iget v4, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->b:I

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->c:I

    iget v5, v1, Lcom/umeng/message/proguard/u;->d:I

    add-int/2addr v5, v2

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->d:I

    iget v6, v1, Lcom/umeng/message/proguard/u;->e:I

    add-int/2addr v6, v2

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->e:I

    iget v7, v1, Lcom/umeng/message/proguard/u;->f:I

    add-int/2addr v7, v2

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->f:I

    iget v8, v1, Lcom/umeng/message/proguard/u;->g:I

    add-int/2addr v8, v2

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->g:I

    iget v9, v1, Lcom/umeng/message/proguard/u;->h:I

    add-int/2addr v9, v2

    iget v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->h:I

    iget v10, v1, Lcom/umeng/message/proguard/u;->i:I

    add-int/2addr v10, v2

    iget v11, v1, Lcom/umeng/message/proguard/u;->j:I

    move-object v2, v12

    invoke-direct/range {v2 .. v11}, Lcom/umeng/message/proguard/u;-><init>(Ljava/lang/String;IIIIIIII)V

    const-string v1, "MsgId=?"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    .line 244
    iget-object v3, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->a:Ljava/lang/String;

    aput-object v3, v2, v0

    .line 245
    iget-object v3, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->j:Lcom/umeng/message/inapp/InAppMessageManager;

    invoke-static {v3}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/inapp/InAppMessageManager;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/umeng/message/proguard/ab;->l:Landroid/net/Uri;

    .line 247
    invoke-virtual {v12}, Lcom/umeng/message/proguard/u;->a()Landroid/content/ContentValues;

    move-result-object v5

    .line 245
    invoke-virtual {v3, v4, v5, v1, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 249
    :cond_0
    new-instance v1, Lcom/umeng/message/proguard/u;

    iget-object v3, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->a:Ljava/lang/String;

    iget v4, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->b:I

    iget v5, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->c:I

    iget v6, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->d:I

    iget v7, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->e:I

    iget v8, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->f:I

    iget v9, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->g:I

    iget v10, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->h:I

    iget v11, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->i:I

    move-object v2, v1

    invoke-direct/range {v2 .. v11}, Lcom/umeng/message/proguard/u;-><init>(Ljava/lang/String;IIIIIIII)V

    .line 251
    iget-object v2, p0, Lcom/umeng/message/inapp/InAppMessageManager$1;->j:Lcom/umeng/message/inapp/InAppMessageManager;

    invoke-static {v2}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/inapp/InAppMessageManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/umeng/message/proguard/ab;->l:Landroid/net/Uri;

    .line 253
    invoke-virtual {v1}, Lcom/umeng/message/proguard/u;->a()Landroid/content/ContentValues;

    move-result-object v1

    .line 251
    invoke-virtual {v2, v3, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 255
    :goto_0
    invoke-static {}, Lcom/umeng/message/inapp/InAppMessageManager;->k()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const-string v3, "store in app cache log success"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 257
    invoke-static {}, Lcom/umeng/message/inapp/InAppMessageManager;->k()Ljava/lang/String;

    move-result-object v2

    const-string v3, "store in app cache log fail"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 258
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
