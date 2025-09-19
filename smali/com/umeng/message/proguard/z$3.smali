.class Lcom/umeng/message/proguard/z$3;
.super Ljava/lang/Object;
.source "UPushNotifyModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/z;->a(Landroid/app/Activity;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/umeng/message/proguard/z;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/z;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/umeng/message/proguard/z$3;->d:Lcom/umeng/message/proguard/z;

    iput-object p2, p0, Lcom/umeng/message/proguard/z$3;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/umeng/message/proguard/z$3;->b:Landroid/content/Intent;

    iput-object p4, p0, Lcom/umeng/message/proguard/z$3;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 122
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/z$3;->d:Lcom/umeng/message/proguard/z;

    iget-object v1, p0, Lcom/umeng/message/proguard/z$3;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/umeng/message/proguard/z$3;->b:Landroid/content/Intent;

    iget-object v3, p0, Lcom/umeng/message/proguard/z$3;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Notify"

    .line 124
    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
