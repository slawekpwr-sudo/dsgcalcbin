.class public final Lcom/umeng/message/notify/UPushMessageNotifyActivity;
.super Landroid/app/Activity;
.source "UPushMessageNotifyActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a(Landroid/content/Intent;)V
    .locals 1

    .line 29
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/y;->a()Lcom/umeng/message/proguard/y;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lcom/umeng/message/proguard/y;->c()V

    .line 31
    invoke-virtual {v0, p0, p1}, Lcom/umeng/message/proguard/y;->a(Landroid/app/Activity;Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    :catchall_0
    invoke-virtual {p0}, Lcom/umeng/message/notify/UPushMessageNotifyActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 16
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    invoke-virtual {p0}, Lcom/umeng/message/notify/UPushMessageNotifyActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/umeng/message/notify/UPushMessageNotifyActivity;->a(Landroid/content/Intent;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 23
    invoke-direct {p0, p1}, Lcom/umeng/message/notify/UPushMessageNotifyActivity;->a(Landroid/content/Intent;)V

    return-void
.end method
