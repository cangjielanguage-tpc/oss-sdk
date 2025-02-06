/**
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package obs4cj. services.model

public class SseKmsHeader {
    // private var encryption = Option<ServerEncryption>.None

    private var sseAlgorithm = SSEAlgorithmEnum.KMS

    private var kmsKeyId = ""

    private var context = ""

    private var projectId = ""

    /**
     * Obtain the project ID.
     *
     * @return projectId Project ID
     */
    public func getProjectId() {
        return projectId
    }

    /**
     * Set the project ID.
     *
     * @param projectId
     *            Project ID
     */
    public func setProjectId(projectId: String) {
        this.projectId = projectId
    }

    /**
     * Obtain the encryption algorithm type. Only KMS is supported.
     *
     * @return Encryption algorithm type
     */
    public func getSSEAlgorithm() {
        return sseAlgorithm
    }

    /**
     * Obtain the master key used in the SSE-KMS mode. If the value is blank,
     * the default master key will be used.
     *
     * @return Master key used in the SSE-KMS mode
     */
    public func getKmsKeyId() {
        return kmsKeyId
    }

    /**
     * Set the master key used in the SSE-KMS mode. If the value is blank, the
     * default master key will be used.
     *
     * @param kmsKeyId
     *            Master key used in the SSE-KMS mode
     */
    public func setKmsKeyId(kmsKeyId: String) {
        this.kmsKeyId = kmsKeyId
    }
}
