.class public final Lcom/umeng/union/UMBoardReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UMBoardReceiver.java"


# static fields
.field private static final a:Ljava/lang/String; = "BoardReceiver"

.field public static final b:Ljava/lang/String; = "action"

.field public static final c:Ljava/lang/String; = "msg"

.field public static final d:I = 0xb


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 1
    new-instance p1, Lcom/umeng/union/UMBoardReceiver$a;

    invoke-direct {p1, p0, p2}, Lcom/umeng/union/UMBoardReceiver$a;-><init>(Lcom/umeng/union/UMBoardReceiver;Landroid/content/Intent;)V

    .line 28
    invoke-static {p1}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method
