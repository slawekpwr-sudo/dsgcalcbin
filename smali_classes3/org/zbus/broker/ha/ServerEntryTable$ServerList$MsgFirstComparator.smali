.class Lorg/zbus/broker/ha/ServerEntryTable$ServerList$MsgFirstComparator;
.super Ljava/lang/Object;
.source "ServerEntryTable.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/ha/ServerEntryTable$ServerList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MsgFirstComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/zbus/broker/ha/ServerEntry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 315
    check-cast p1, Lorg/zbus/broker/ha/ServerEntry;

    check-cast p2, Lorg/zbus/broker/ha/ServerEntry;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$MsgFirstComparator;->compare(Lorg/zbus/broker/ha/ServerEntry;Lorg/zbus/broker/ha/ServerEntry;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/zbus/broker/ha/ServerEntry;Lorg/zbus/broker/ha/ServerEntry;)I
    .locals 5

    .line 318
    iget-wide v0, p2, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    iget-wide v2, p1, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-gez v4, :cond_1

    const/4 p1, -0x1

    return p1

    .line 321
    :cond_1
    iget p1, p1, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    iget p2, p2, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    sub-int/2addr p1, p2

    return p1
.end method
