.class Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;
.super Ljava/lang/Object;
.source "UmengSplashMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->onLoadImage([Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;


# direct methods
.method constructor <init>(Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 140
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    iget-object v0, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object v0, v0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {v0}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->d(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v4, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object v4, v4, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {v4}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->e(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->a(Lcom/umeng/message/inapp/UmengSplashMessageActivity;J)J

    .line 141
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->f(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/umeng/message/proguard/x;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/x;

    move-result-object v0

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->c(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Lcom/umeng/message/entity/UInAppMessage;

    move-result-object p1

    iget-object v1, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    .line 142
    invoke-static {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->c(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Lcom/umeng/message/entity/UInAppMessage;

    move-result-object p1

    iget v2, p1, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    iget-object v3, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object v3, v3, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->n(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Z

    move-result v3

    invoke-static {p1, v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->c(Lcom/umeng/message/inapp/UmengSplashMessageActivity;Z)I

    move-result v4

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    iget-object v3, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object v3, v3, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->l(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Z

    move-result v3

    invoke-static {p1, v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->c(Lcom/umeng/message/inapp/UmengSplashMessageActivity;Z)I

    move-result v5

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    iget-object v3, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object v3, v3, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    .line 143
    invoke-static {v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->k(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)Z

    move-result v3

    invoke-static {p1, v3}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->c(Lcom/umeng/message/inapp/UmengSplashMessageActivity;Z)I

    move-result v6

    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->d(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)J

    move-result-wide v7

    long-to-int v8, v7

    const/4 v3, 0x1

    const/4 v7, 0x1

    const/4 v9, 0x0

    .line 141
    invoke-virtual/range {v0 .. v9}, Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;IIIIIIII)V

    .line 144
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-static {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->g(Lcom/umeng/message/inapp/UmengSplashMessageActivity;)V

    .line 145
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1$4;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;

    iget-object p1, p1, Lcom/umeng/message/inapp/UmengSplashMessageActivity$1;->a:Lcom/umeng/message/inapp/UmengSplashMessageActivity;

    invoke-virtual {p1}, Lcom/umeng/message/inapp/UmengSplashMessageActivity;->finish()V

    return-void
.end method
