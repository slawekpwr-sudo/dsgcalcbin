.class public Lcom/umeng/message/common/UPushReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UPushReceiver.java"


# static fields
.field private static volatile a:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static a(Z)V
    .locals 0

    .line 17
    sput-boolean p0, Lcom/umeng/message/common/UPushReceiver;->a:Z

    return-void
.end method

.method public static a()Z
    .locals 1

    .line 21
    sget-boolean v0, Lcom/umeng/message/common/UPushReceiver;->a:Z

    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 26
    sget-boolean p1, Lcom/umeng/message/common/UPushReceiver;->a:Z

    if-eqz p1, :cond_0

    .line 27
    invoke-static {p2}, Lcom/umeng/message/proguard/f;->a(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
