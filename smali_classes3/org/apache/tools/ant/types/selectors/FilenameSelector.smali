.class public Lorg/apache/tools/ant/types/selectors/FilenameSelector;
.super Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;
.source "FilenameSelector.java"


# static fields
.field public static final CASE_KEY:Ljava/lang/String; = "casesensitive"

.field public static final NAME_KEY:Ljava/lang/String; = "name"

.field public static final NEGATE_KEY:Ljava/lang/String; = "negate"


# instance fields
.field private casesensitive:Z

.field private negated:Z

.field private pattern:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->pattern:Ljava/lang/String;

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->casesensitive:Z

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->negated:Z

    return-void
.end method


# virtual methods
.method public isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .locals 0

    .line 159
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->validate()V

    .line 161
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->pattern:Ljava/lang/String;

    iget-boolean p3, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->casesensitive:Z

    invoke-static {p1, p2, p3}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    iget-boolean p2, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->negated:Z

    const/4 p3, 0x1

    xor-int/2addr p2, p3

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    return p3
.end method

.method public setCasesensitive(Z)V
    .locals 0

    .line 95
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->casesensitive:Z

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 2

    .line 81
    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x2f

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x5c

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 83
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "**"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 86
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->pattern:Ljava/lang/String;

    return-void
.end method

.method public setNegate(Z)V
    .locals 0

    .line 107
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->negated:Z

    return-void
.end method

.method public setParameters([Lorg/apache/tools/ant/types/Parameter;)V
    .locals 4

    .line 117
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/selectors/BaseExtendSelector;->setParameters([Lorg/apache/tools/ant/types/Parameter;)V

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    .line 119
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_3

    .line 120
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    .line 121
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 122
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->setName(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const-string v2, "casesensitive"

    .line 123
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 124
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->setCasesensitive(Z)V

    goto :goto_1

    :cond_1
    const-string v2, "negate"

    .line 126
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 127
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->setNegate(Z)V

    goto :goto_1

    .line 129
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "Invalid parameter "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->setError(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 55
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{filenameselector name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 56
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->pattern:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " negate: "

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 58
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->negated:Z

    const-string v2, "true"

    const-string v3, "false"

    if-eqz v1, :cond_0

    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_0
    const-string v1, " casesensitive: "

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 64
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->casesensitive:Z

    if-eqz v1, :cond_1

    .line 65
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 67
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    const-string v1, "}"

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifySettings()V
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->pattern:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "The name attribute is required"

    .line 142
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/FilenameSelector;->setError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
