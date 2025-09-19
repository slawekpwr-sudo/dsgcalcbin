.class public Lio/rong/imkit/model/Event$ShowLoginBarEvent;
.super Ljava/lang/Object;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/model/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShowLoginBarEvent"
.end annotation


# instance fields
.field private isShowBar:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 996
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 997
    iput-boolean p1, p0, Lio/rong/imkit/model/Event$ShowLoginBarEvent;->isShowBar:Z

    return-void
.end method


# virtual methods
.method public isShowBar()Z
    .locals 1

    .line 1001
    iget-boolean v0, p0, Lio/rong/imkit/model/Event$ShowLoginBarEvent;->isShowBar:Z

    return v0
.end method

.method public setShowBar(Z)V
    .locals 0

    .line 1005
    iput-boolean p1, p0, Lio/rong/imkit/model/Event$ShowLoginBarEvent;->isShowBar:Z

    return-void
.end method
