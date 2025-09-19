.class public Lcom/yanhua/ble/Ble$LocalBinder;
.super Landroid/os/Binder;
.source "Ble.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/ble/Ble;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LocalBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/ble/Ble;


# direct methods
.method public constructor <init>(Lcom/yanhua/ble/Ble;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/yanhua/ble/Ble$LocalBinder;->this$0:Lcom/yanhua/ble/Ble;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/yanhua/ble/Ble;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/yanhua/ble/Ble$LocalBinder;->this$0:Lcom/yanhua/ble/Ble;

    return-object v0
.end method
