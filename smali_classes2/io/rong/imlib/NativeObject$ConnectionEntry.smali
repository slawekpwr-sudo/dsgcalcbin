.class public Lio/rong/imlib/NativeObject$ConnectionEntry;
.super Ljava/lang/Object;
.source "NativeObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/NativeObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConnectionEntry"
.end annotation


# instance fields
.field private duration:I

.field private error:I

.field private host:Ljava/lang/String;

.field private netType:I

.field private port:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 730
    iput v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->error:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 775
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 777
    :cond_1
    check-cast p1, Lio/rong/imlib/NativeObject$ConnectionEntry;

    .line 779
    iget v2, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->port:I

    iget v3, p1, Lio/rong/imlib/NativeObject$ConnectionEntry;->port:I

    if-eq v2, v3, :cond_2

    return v1

    .line 780
    :cond_2
    iget-object v2, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->host:Ljava/lang/String;

    iget-object p1, p1, Lio/rong/imlib/NativeObject$ConnectionEntry;->host:Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_5
    :goto_1
    return v1
.end method

.method public getDuration()I
    .locals 1

    .line 757
    iget v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->duration:I

    return v0
.end method

.method public getError()I
    .locals 1

    .line 765
    iget v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->error:I

    return v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 733
    iget-object v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getNetType()I
    .locals 1

    .line 749
    iget v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->netType:I

    return v0
.end method

.method public getPort()I
    .locals 1

    .line 741
    iget v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->port:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 785
    iget-object v0, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->host:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 786
    iget v1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->port:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setDuration(I)V
    .locals 0

    .line 761
    iput p1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->duration:I

    return-void
.end method

.method public setError(I)V
    .locals 0

    .line 769
    iput p1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->error:I

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .locals 0

    .line 737
    iput-object p1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->host:Ljava/lang/String;

    return-void
.end method

.method public setNetType(I)V
    .locals 0

    .line 753
    iput p1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->netType:I

    return-void
.end method

.method public setPort(I)V
    .locals 0

    .line 745
    iput p1, p0, Lio/rong/imlib/NativeObject$ConnectionEntry;->port:I

    return-void
.end method
