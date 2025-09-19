.class public final Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/utils/DiskLruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Snapshot"
.end annotation


# instance fields
.field private final ins:[Ljava/io/InputStream;

.field private final key:Ljava/lang/String;

.field private final lengths:[J

.field private final sequenceNumber:J

.field final synthetic this$0:Lcom/yanhua/femv2/utils/DiskLruCache;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/utils/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;[J)V
    .locals 0

    .line 671
    iput-object p1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 672
    iput-object p2, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->key:Ljava/lang/String;

    .line 673
    iput-wide p3, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->sequenceNumber:J

    .line 674
    iput-object p5, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    .line 675
    iput-object p6, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->lengths:[J

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/utils/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;[JLcom/yanhua/femv2/utils/DiskLruCache$1;)V
    .locals 0

    .line 665
    invoke-direct/range {p0 .. p6}, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;-><init>(Lcom/yanhua/femv2/utils/DiskLruCache;Ljava/lang/String;J[Ljava/io/InputStream;[J)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 703
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 704
    invoke-static {v3}, Lcom/yanhua/femv2/utils/Util;->closeQuietly(Ljava/io/Closeable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public edit()Lcom/yanhua/femv2/utils/DiskLruCache$Editor;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 684
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->this$0:Lcom/yanhua/femv2/utils/DiskLruCache;

    iget-object v1, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->key:Ljava/lang/String;

    iget-wide v2, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->sequenceNumber:J

    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1600(Lcom/yanhua/femv2/utils/DiskLruCache;Ljava/lang/String;J)Lcom/yanhua/femv2/utils/DiskLruCache$Editor;

    move-result-object v0

    return-object v0
.end method

.method public getInputStream(I)Ljava/io/InputStream;
    .locals 1

    .line 689
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->ins:[Ljava/io/InputStream;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getLength(I)J
    .locals 3

    .line 699
    iget-object v0, p0, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->lengths:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 694
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/utils/DiskLruCache$Snapshot;->getInputStream(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/DiskLruCache;->access$1700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
