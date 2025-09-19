.class Lorg/zbus/broker/ha/ServerEntryTable$ServerList$ConsumerFirstComparator;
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
    name = "ConsumerFirstComparator"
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

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 306
    check-cast p1, Lorg/zbus/broker/ha/ServerEntry;

    check-cast p2, Lorg/zbus/broker/ha/ServerEntry;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList$ConsumerFirstComparator;->compare(Lorg/zbus/broker/ha/ServerEntry;Lorg/zbus/broker/ha/ServerEntry;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/zbus/broker/ha/ServerEntry;Lorg/zbus/broker/ha/ServerEntry;)I
    .locals 2

    .line 309
    iget v0, p2, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    iget v1, p1, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    sub-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v0

    .line 311
    :cond_0
    iget-wide v0, p2, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    iget-wide p1, p1, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    sub-long/2addr v0, p1

    long-to-int p1, v0

    return p1
.end method
