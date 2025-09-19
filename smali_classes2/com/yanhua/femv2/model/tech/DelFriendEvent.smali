.class public Lcom/yanhua/femv2/model/tech/DelFriendEvent;
.super Ljava/lang/Object;
.source "DelFriendEvent.java"


# instance fields
.field friendId:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/yanhua/femv2/model/tech/DelFriendEvent;->friendId:I

    return-void
.end method


# virtual methods
.method public getFriendId()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/yanhua/femv2/model/tech/DelFriendEvent;->friendId:I

    return v0
.end method

.method public setFriendId(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/yanhua/femv2/model/tech/DelFriendEvent;->friendId:I

    return-void
.end method
