.class public Lorg/apache/tools/ant/types/Resource;
.super Lorg/apache/tools/ant/types/DataType;
.source "Resource.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/lang/Comparable;
.implements Lorg/apache/tools/ant/types/ResourceCollection;


# static fields
.field protected static final MAGIC:I

.field private static final NULL_NAME:I

.field public static final UNKNOWN_DATETIME:J = 0x0L

.field public static final UNKNOWN_SIZE:J = -0x1L


# instance fields
.field private directory:Ljava/lang/Boolean;

.field private exists:Ljava/lang/Boolean;

.field private lastmodified:Ljava/lang/Long;

.field private name:Ljava/lang/String;

.field private size:Ljava/lang/Long;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "Resource"

    .line 47
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Resource;->getMagicNumber([B)I

    move-result v0

    sput v0, Lorg/apache/tools/ant/types/Resource;->MAGIC:I

    const-string v0, "null name"

    .line 49
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/types/Resource;->getMagicNumber([B)I

    move-result v0

    sput v0, Lorg/apache/tools/ant/types/Resource;->NULL_NAME:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->exists:Ljava/lang/Boolean;

    .line 62
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->lastmodified:Ljava/lang/Long;

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->directory:Ljava/lang/Boolean;

    .line 64
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->size:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 6

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 81
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;ZJZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZJ)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    .line 93
    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;ZJZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZJZ)V
    .locals 8

    const-wide/16 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    move v5, p5

    .line 107
    invoke-direct/range {v0 .. v7}, Lorg/apache/tools/ant/types/Resource;-><init>(Ljava/lang/String;ZJZJ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZJZJ)V
    .locals 1

    .line 121
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->exists:Ljava/lang/Boolean;

    .line 62
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->lastmodified:Ljava/lang/Long;

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->directory:Ljava/lang/Boolean;

    .line 64
    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->size:Ljava/lang/Long;

    .line 122
    iput-object p1, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    .line 123
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Resource;->setName(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/types/Resource;->setExists(Z)V

    .line 125
    invoke-virtual {p0, p3, p4}, Lorg/apache/tools/ant/types/Resource;->setLastModified(J)V

    .line 126
    invoke-virtual {p0, p5}, Lorg/apache/tools/ant/types/Resource;->setDirectory(Z)V

    .line 127
    invoke-virtual {p0, p6, p7}, Lorg/apache/tools/ant/types/Resource;->setSize(J)V

    return-void
.end method

.method protected static getMagicNumber([B)I
    .locals 1

    .line 57
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .line 255
    :try_start_0
    invoke-super {p0}, Lorg/apache/tools/ant/types/DataType;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 257
    :catch_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "CloneNotSupportedException for a Resource caught. Derived classes must support cloning."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 1

    .line 271
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    invoke-interface {v0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 274
    :cond_0
    instance-of v0, p1, Lorg/apache/tools/ant/types/Resource;

    if-eqz v0, :cond_1

    .line 278
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 275
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can only be compared with Resources"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 288
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 291
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Resource;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 320
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getLastModified()J
    .locals 5

    .line 184
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    return-wide v0

    .line 187
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->lastmodified:Ljava/lang/Long;

    if-nez v0, :cond_1

    goto :goto_0

    .line 190
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    move-wide v1, v3

    :cond_3
    :goto_0
    return-wide v1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 143
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 333
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 334
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    return-object v0

    .line 336
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getSize()J
    .locals 2

    .line 241
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->getSize()J

    move-result-wide v0

    return-wide v0

    .line 244
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->size:Ljava/lang/Long;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, -0x1

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 300
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 301
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0

    .line 303
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    .line 304
    sget v1, Lorg/apache/tools/ant/types/Resource;->MAGIC:I

    if-nez v0, :cond_1

    sget v0, Lorg/apache/tools/ant/types/Resource;->NULL_NAME:I

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int v1, v1, v0

    return v1
.end method

.method public isDirectory()Z
    .locals 1

    .line 208
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isDirectory()Z

    move-result v0

    return v0

    .line 212
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->directory:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isExists()Z
    .locals 1

    .line 161
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    move-result v0

    return v0

    .line 165
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->exists:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isFilesystemOnly()Z
    .locals 1

    .line 380
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->isFilesystemOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 345
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->iterator()Ljava/util/Iterator;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/apache/tools/ant/types/Resource$1;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/types/Resource$1;-><init>(Lorg/apache/tools/ant/types/Resource;)V

    :goto_0
    return-object v0
.end method

.method public setDirectory(Z)V
    .locals 0

    .line 220
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->checkAttributesAllowed()V

    if-eqz p1, :cond_0

    .line 221
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    iput-object p1, p0, Lorg/apache/tools/ant/types/Resource;->directory:Ljava/lang/Boolean;

    return-void
.end method

.method public setExists(Z)V
    .locals 0

    .line 173
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->checkAttributesAllowed()V

    if-eqz p1, :cond_0

    .line 174
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    iput-object p1, p0, Lorg/apache/tools/ant/types/Resource;->exists:Ljava/lang/Boolean;

    return-void
.end method

.method public setLastModified(J)V
    .locals 1

    .line 199
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->checkAttributesAllowed()V

    .line 200
    new-instance v0, Ljava/lang/Long;

    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->lastmodified:Ljava/lang/Long;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 152
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->checkAttributesAllowed()V

    .line 153
    iput-object p1, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 413
    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->exists:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->lastmodified:Ljava/lang/Long;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->directory:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/types/Resource;->size:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 420
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 418
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setSize(J)V
    .locals 4

    .line 230
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->checkAttributesAllowed()V

    .line 231
    new-instance v0, Ljava/lang/Long;

    const-wide/16 v1, -0x1

    cmp-long v3, p1, v1

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    move-wide p1, v1

    :goto_0
    invoke-direct {v0, p1, p2}, Ljava/lang/Long;-><init>(J)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/Resource;->size:Ljava/lang/Long;

    return-void
.end method

.method public size()I
    .locals 1

    .line 370
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public final toLongString()Ljava/lang/String;
    .locals 2

    .line 404
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/Resource;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Resource;->toLongString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getDataTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 389
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 390
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getCheckedRef()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 392
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "(anonymous)"

    :cond_1
    return-object v0
.end method
