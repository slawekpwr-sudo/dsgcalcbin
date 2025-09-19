.class public Lorg/apache/tools/ant/types/selectors/TypeSelector;
.super Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;
.source "TypeSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;
    }
.end annotation


# static fields
.field public static final TYPE_KEY:Ljava/lang/String; = "type"


# instance fields
.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .locals 0

    .line 108
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/TypeSelector;->validate()V

    .line 110
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 111
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    const-string p2, "dir"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 113
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    const-string p2, "file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setParameters([Lorg/apache/tools/ant/types/Parameter;)V
    .locals 4

    .line 70
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;->setParameters([Lorg/apache/tools/ant/types/Parameter;)V

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 72
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 73
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "type"

    .line 74
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 75
    new-instance v1, Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;

    invoke-direct {v1}, Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;-><init>()V

    .line 76
    aget-object v2, p1, v0

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;->setValue(Ljava/lang/String;)V

    .line 77
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/TypeSelector;->setType(Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;)V

    goto :goto_1

    .line 79
    :cond_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Invalid parameter "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/TypeSelector;->setError(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setType(Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;)V
    .locals 0

    .line 60
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/TypeSelector$FileType;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 49
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{typeselector type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 50
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "}"

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 52
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifySettings()V
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/TypeSelector;->type:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "The type attribute is required"

    .line 92
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/TypeSelector;->setError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
