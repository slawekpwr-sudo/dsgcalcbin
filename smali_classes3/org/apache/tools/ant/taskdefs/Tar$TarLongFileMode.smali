.class public Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Tar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Tar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TarLongFileMode"
.end annotation


# static fields
.field public static final FAIL:Ljava/lang/String; = "fail"

.field public static final GNU:Ljava/lang/String; = "gnu"

.field public static final OMIT:Ljava/lang/String; = "omit"

.field public static final TRUNCATE:Ljava/lang/String; = "truncate"

.field public static final WARN:Ljava/lang/String; = "warn"


# instance fields
.field private final validModes:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 845
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    const-string v0, "warn"

    const-string v1, "fail"

    const-string v2, "truncate"

    const-string v3, "gnu"

    const-string v4, "omit"

    .line 841
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->validModes:[Ljava/lang/String;

    .line 846
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValues()[Ljava/lang/String;
    .locals 1

    .line 853
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->validModes:[Ljava/lang/String;

    return-object v0
.end method

.method public isFailMode()Z
    .locals 2

    .line 881
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "fail"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isGnuMode()Z
    .locals 2

    .line 874
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gnu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isOmitMode()Z
    .locals 2

    .line 888
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "omit"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isTruncateMode()Z
    .locals 2

    .line 860
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "truncate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isWarnMode()Z
    .locals 2

    .line 867
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Tar$TarLongFileMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v1, "warn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
