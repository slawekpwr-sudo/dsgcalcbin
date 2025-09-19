.class public Lcom/umeng/message/proguard/y;
.super Ljava/lang/Object;
.source "UPushNotifyManager.java"

# interfaces
.implements Lcom/umeng/message/api/UPushMessageNotifyApi;


# static fields
.field private static volatile c:Lcom/umeng/message/proguard/y;


# instance fields
.field private final a:Lcom/umeng/message/proguard/z;

.field private volatile b:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lcom/umeng/message/proguard/z;

    invoke-direct {v0}, Lcom/umeng/message/proguard/z;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    return-void
.end method

.method public static a()Lcom/umeng/message/proguard/y;
    .locals 2

    .line 26
    sget-object v0, Lcom/umeng/message/proguard/y;->c:Lcom/umeng/message/proguard/y;

    if-nez v0, :cond_1

    .line 27
    const-class v0, Lcom/umeng/message/proguard/y;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Lcom/umeng/message/proguard/y;->c:Lcom/umeng/message/proguard/y;

    if-nez v1, :cond_0

    .line 29
    new-instance v1, Lcom/umeng/message/proguard/y;

    invoke-direct {v1}, Lcom/umeng/message/proguard/y;-><init>()V

    sput-object v1, Lcom/umeng/message/proguard/y;->c:Lcom/umeng/message/proguard/y;

    .line 31
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 33
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/message/proguard/y;->c:Lcom/umeng/message/proguard/y;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/Activity;Landroid/content/Intent;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0, p1, p2}, Lcom/umeng/message/proguard/z;->a(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/z;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/z;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method public b()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/umeng/message/proguard/y;->b:Z

    return v0
.end method

.method public c()V
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/umeng/message/proguard/y;->b:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lcom/umeng/message/proguard/y;->b:Z

    .line 45
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/z;->a()V

    return-void
.end method

.method public isEnabled()Z
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/z;->b()Z

    move-result v0

    return v0
.end method

.method public setCallback(Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/api/UPushMessageNotifyApi$Callback;)V

    return-void
.end method

.method public setEnable(Z)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/umeng/message/proguard/y;->a:Lcom/umeng/message/proguard/z;

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/z;->a(Z)V

    return-void
.end method
