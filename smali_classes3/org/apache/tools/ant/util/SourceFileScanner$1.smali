.class Lorg/apache/tools/ant/util/SourceFileScanner$1;
.super Lorg/apache/tools/ant/types/resources/FileResource;
.source "SourceFileScanner.java"


# instance fields
.field private final synthetic this$0:Lorg/apache/tools/ant/util/SourceFileScanner;

.field private final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/util/SourceFileScanner;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 95
    invoke-direct {p0, p2, p3}, Lorg/apache/tools/ant/types/resources/FileResource;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->this$0:Lorg/apache/tools/ant/util/SourceFileScanner;

    iput-object p4, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->val$name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/util/SourceFileScanner$1;->val$name:Ljava/lang/String;

    return-object v0
.end method
