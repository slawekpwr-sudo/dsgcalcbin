.class public interface abstract Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;
.super Ljava/lang/Object;
.source "Controller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CurrentConnectModeListener"
.end annotation


# virtual methods
.method public abstract changeSuccess(Ljava/util/concurrent/LinkedBlockingQueue;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract currentMode(I)V
.end method
